From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openal: 1.24.3 -> 1.25.2
Date: Sun, 28 Dec 2025 07:37:32 +0000
Message-ID: <474739.patch.d4b1f85d1fc0@nixpkgs.nixlore.dev>
In-Reply-To: <474739@nixpkgs.nixlore.dev>
References: <474739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474739/commits/d4b1f85d1fc0e0c949db634ef4f75fb4113cc16f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openal-soft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openal-soft/package.nix b/pkgs/by-name/op/openal-soft/package.nix
index 76430b24fede..71d37284d240 100644
--- a/pkgs/by-name/op/openal-soft/package.nix
+++ b/pkgs/by-name/op/openal-soft/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openal-soft";
-  version = "1.24.3";
+  version = "1.25.2";
 
   src = fetchFromGitHub {
     owner = "kcat";
     repo = "openal-soft";
     tag = finalAttrs.version;
-    hash = "sha256-VQa3FD9NyvDv/+VbU+5lmV0LteiioJHpRkr1lnCn1g4=";
+    hash = "sha256-+yG5qB5sg86RgmFIaPNNsLZZ1IM0AvNdzWPVN/PQLGw=";
   };
 
   strictDeps = true;
