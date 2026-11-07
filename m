From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: 2026.10.2 -> 2026.10.4 https://github.com/bitwarden/clients/releases/tag/desktop-v2026.10.3 https://github.com/bitwarden/clients/releases/tag/desktop-v2026.10.4
Date: Sat, 07 Nov 2026 08:30:42 +0000
Message-ID: <584331.patch.8870b30cc8cf@nixpkgs.nixlore.dev>
In-Reply-To: <584331@nixpkgs.nixlore.dev>
References: <584331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584331/commits/8870b30cc8cf6b63bd207fd9942b65a2481790ca
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 87d27e73dd04..9d7fdba49083 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -27,13 +27,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "bitwarden-desktop";
-  version = "2026.10.2";
+  version = "2026.10.4";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     tag = "desktop-v${finalAttrs.version}";
-    hash = "sha256-bSkS7WNIpXaOwkgfld4CtQBKhz1vLeVlWbK6Qeb++T4=";
+    hash = "sha256-SwUuUNhn1bOg9+xAA3UTxci+jcvGJdVsNwZI1doft4M=";
   };
 
   patches = [
@@ -74,7 +74,7 @@ buildNpmPackage (finalAttrs: {
 
   npmWorkspace = "apps/desktop";
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-6x1qc8cVuBdvZ2W133ajYOKpUz29qda5cECmNvlS9rg=";
+  npmDepsHash = "sha256-PRa68CQEg734mHoqU42KMlopEQaADsd9LRwEaTzfQLY=";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
