From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gmic-qt: 3.5.0 -> 343
Date: Mon, 11 May 2026 14:54:19 +0000
Message-ID: <519050.patch.fd2efbda5986@nixpkgs.nixlore.dev>
In-Reply-To: <519050@nixpkgs.nixlore.dev>
References: <519050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519050/commits/fd2efbda5986a69c898053eff9f614e6d5abb3fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
index f57f0c010610..6319e424056b 100644
--- a/pkgs/by-name/gm/gmic-qt/package.nix
+++ b/pkgs/by-name/gm/gmic-qt/package.nix
@@ -50,13 +50,13 @@ assert lib.assertMsg (builtins.all (d: d != null)
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gmic-qt${lib.optionalString (variant != "standalone") "-${variant}"}";
-  version = "3.5.0";
+  version = "343";
 
   src = fetchFromGitHub {
     owner = "GreycLab";
     repo = "gmic-qt";
     rev = "v.${finalAttrs.version}";
-    hash = "sha256-1fav1O75HBC7ySBgybn4goLFkX6HFbwRHARncfbkaoM=";
+    hash = "sha256-fM6dBxBC2b1/v+rfiP//QaAcTJmMtYPn4OUNwVqKhYk=";
   };
 
   nativeBuildInputs = [
