From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osi: 0.108.11 -> 0.108.12
Date: Thu, 12 Mar 2026 01:50:39 +0000
Message-ID: <499116.patch.40f55e9a5a16@nixpkgs.nixlore.dev>
In-Reply-To: <499116@nixpkgs.nixlore.dev>
References: <499116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499116/commits/40f55e9a5a168ed1d06f9890b7a61232efc416df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osi/package.nix b/pkgs/by-name/os/osi/package.nix
index ea62d9ce638a..e30497d8d902 100644
--- a/pkgs/by-name/os/osi/package.nix
+++ b/pkgs/by-name/os/osi/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osi";
-  version = "0.108.11";
+  version = "0.108.12";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "Osi";
     rev = "releases/${finalAttrs.version}";
-    hash = "sha256-3aTO7JGEOP/RCOZ1X9b68rrtv6T78euf1TYGTjyXSRE=";
+    hash = "sha256-58wG0S3tkDfFUKTVcDQg4Ft2gGmnZHNoHXaWVoWdR0Y=";
   };
 
   buildInputs = [
