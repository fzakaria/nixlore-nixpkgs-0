From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ueransim: 3.3.0 -> 3.4.0
Date: Mon, 07 Dec 2026 18:06:53 +0000
Message-ID: <598856.patch.64b38fb85538@nixpkgs.nixlore.dev>
In-Reply-To: <598856@nixpkgs.nixlore.dev>
References: <598856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598856/commits/64b38fb85538ad6337e6a77da5bdfc2a5fb32af7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/ueransim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ue/ueransim/package.nix b/pkgs/by-name/ue/ueransim/package.nix
index fc273bc34371..c739e39dae10 100644
--- a/pkgs/by-name/ue/ueransim/package.nix
+++ b/pkgs/by-name/ue/ueransim/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ueransim";
-  version = "3.3.0";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "aligungr";
     repo = "ueransim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lTo/XYkRddyNdOpNO7MIAwq5mKMHDarCVzXjDomeXec=";
+    hash = "sha256-fIWHnoqpC4qUBW4PXaYG9B9Ix0XmwkdMeHd5t3aAkfg=";
   };
 
   nativeBuildInputs = [
