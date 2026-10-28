From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oklch-color-picker: 2.4.2 -> 2.4.3
Date: Wed, 28 Oct 2026 23:56:42 +0000
Message-ID: <580305.patch.e763e83cc048@nixpkgs.nixlore.dev>
In-Reply-To: <580305@nixpkgs.nixlore.dev>
References: <580305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580305/commits/e763e83cc0481e7de02342fede64c6e0749d940e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/oklch-color-picker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
index 9c22ffd5f7ca..da0169038d79 100644
--- a/pkgs/by-name/ok/oklch-color-picker/package.nix
+++ b/pkgs/by-name/ok/oklch-color-picker/package.nix
@@ -20,16 +20,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oklch-color-picker";
-  version = "2.4.2";
+  version = "2.4.3";
 
   src = fetchFromGitHub {
     owner = "eero-lehtinen";
     repo = "oklch-color-picker";
     tag = finalAttrs.version;
-    hash = "sha256-HPrI5NCQSNezqagM9HHMhNVY3s7F7emGEjmerIe7bLM=";
+    hash = "sha256-ktgxOEg+Za9930bUjmapYR449q6f+bq+EpeKvjRVN8M=";
   };
 
-  cargoHash = "sha256-+HgTl+LH9hcgPxRCEG4j9gLvbsxGRWWbMoF6+4Nkt6I=";
+  cargoHash = "sha256-EtPJ+TPQvpifIzYDgoyfw2yYFZ/USmCd1bh2//9r08c=";
 
   nativeBuildInputs = [
     copyDesktopItems
