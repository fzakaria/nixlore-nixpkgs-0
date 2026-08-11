From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.consese-json: add dwt as maintainer
Date: Tue, 11 Aug 2026 19:50:13 +0000
Message-ID: <551593.patch.0fde879b5ec9@nixpkgs.nixlore.dev>
In-Reply-To: <551593@nixpkgs.nixlore.dev>
References: <551593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551593/commits/0fde879b5ec99e3aed045c7010abbe68f4fa86f3
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/condense-json/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/condense-json/default.nix b/pkgs/development/python-modules/condense-json/default.nix
index 186f60d7aadc..e903609eaa9c 100644
--- a/pkgs/development/python-modules/condense-json/default.nix
+++ b/pkgs/development/python-modules/condense-json/default.nix
@@ -34,6 +34,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/simonw/condense-json";
     changelog = "https://github.com/simonw/condense-json/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ josh ];
+    maintainers = with lib.maintainers; [
+      josh
+      dwt
+    ];
   };
 }
