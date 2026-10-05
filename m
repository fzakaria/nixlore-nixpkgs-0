From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oklch-color-picker: 2.4.1 -> 2.4.2
Date: Mon, 05 Oct 2026 16:24:19 +0000
Message-ID: <570564.patch.be39e51ed43e@nixpkgs.nixlore.dev>
In-Reply-To: <570564@nixpkgs.nixlore.dev>
References: <570564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570564/commits/be39e51ed43e29bce164d7a5a538edcd9018926e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ok/oklch-color-picker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
index 43e7276ea6ab..9c22ffd5f7ca 100644
--- a/pkgs/by-name/ok/oklch-color-picker/package.nix
+++ b/pkgs/by-name/ok/oklch-color-picker/package.nix
@@ -20,16 +20,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oklch-color-picker";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "eero-lehtinen";
     repo = "oklch-color-picker";
     tag = finalAttrs.version;
-    hash = "sha256-1QKI88aYJDVRuSeu6rweM2NpshvD2NDa4vSDPkSVcvY=";
+    hash = "sha256-HPrI5NCQSNezqagM9HHMhNVY3s7F7emGEjmerIe7bLM=";
   };
 
-  cargoHash = "sha256-WLeF8+KHmOReg6gtvKp/V2gZJPdDlplg/okG9+yA7ek=";
+  cargoHash = "sha256-+HgTl+LH9hcgPxRCEG4j9gLvbsxGRWWbMoF6+4Nkt6I=";
 
   nativeBuildInputs = [
     copyDesktopItems
