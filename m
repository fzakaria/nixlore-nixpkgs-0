From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dumpifs: add unfree license
Date: Tue, 08 Sep 2026 18:27:22 +0000
Message-ID: <561360.patch.7762802708f3@nixpkgs.nixlore.dev>
In-Reply-To: <561360@nixpkgs.nixlore.dev>
References: <561360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561360/commits/7762802708f34eb6291ca7ff0e4fa4f6e8449da0
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No license statement exists upstream
---
 pkgs/by-name/du/dumpifs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/du/dumpifs/package.nix b/pkgs/by-name/du/dumpifs/package.nix
index c01a80115082..8009e51c7f2b 100644
--- a/pkgs/by-name/du/dumpifs/package.nix
+++ b/pkgs/by-name/du/dumpifs/package.nix
@@ -51,5 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/askac/dumpifs";
     platforms = lib.platforms.unix;
     mainProgram = "dumpifs";
+    license = lib.licenses.unfree;
   };
 })
