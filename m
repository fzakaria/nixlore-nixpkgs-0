From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fermyon-spin: 4.1.0 -> 4.2.2
Date: Fri, 09 Oct 2026 18:49:02 +0000
Message-ID: <572213.patch.2de1a6e07152@nixpkgs.nixlore.dev>
In-Reply-To: <572213@nixpkgs.nixlore.dev>
References: <572213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572213/commits/2de1a6e07152f366d0c7d72c75496d19dc7446a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fermyon-spin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/fermyon-spin/package.nix b/pkgs/by-name/fe/fermyon-spin/package.nix
index 90c7ba73085c..a3a14abe4e4e 100644
--- a/pkgs/by-name/fe/fermyon-spin/package.nix
+++ b/pkgs/by-name/fe/fermyon-spin/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fermyon-spin";
-  version = "4.1.0";
+  version = "4.2.2";
 
   src = fetchFromGitHub {
     owner = "spinframework";
     repo = "spin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GeomzOM9ihGv4iPb95PEBXFre6oOsJfNKEef4MinBmg=";
+    hash = "sha256-3FskZe64sWorAm6B4Hqln43HrTDl2os5CcpQIy3FFYg=";
   };
 
-  cargoHash = "sha256-EIrbvZkWxsJTzrLDZuzmQ1UmwAbVZwTv/DhA+o0pUlY=";
+  cargoHash = "sha256-eBtHRTIDROM3r2zhyIcp1jaj2TmJ3akYeRRMwZ6B0AM=";
 
   nativeBuildInputs = [
     pkg-config
