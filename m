From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.adsbcot: support darwin
Date: Tue, 17 Nov 2026 05:43:14 +0000
Message-ID: <589337.patch.798a64f4585f@nixpkgs.nixlore.dev>
In-Reply-To: <589337@nixpkgs.nixlore.dev>
References: <589337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589337/commits/798a64f4585f8a1ca377cb1d0283805f0e8a1ef8
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adsbcot/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/adsbcot/default.nix b/pkgs/development/python-modules/adsbcot/default.nix
index 10eecfa5ba0a..e103ff98202b 100644
--- a/pkgs/development/python-modules/adsbcot/default.nix
+++ b/pkgs/development/python-modules/adsbcot/default.nix
@@ -51,6 +51,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/snstac/adsbcot/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ felbinger ];
-    platforms = lib.platforms.linux;
   };
 })
