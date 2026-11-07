From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oboete: 0.2.7 -> 0.2.8
Date: Sat, 07 Nov 2026 13:40:07 +0000
Message-ID: <584491.patch.5f52a6586273@nixpkgs.nixlore.dev>
In-Reply-To: <584491@nixpkgs.nixlore.dev>
References: <584491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584491/commits/5f52a658627325915866b757b42079da02edd73b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mariinkys/oboete/compare/0.2.7...0.2.8

Changelog: https://github.com/mariinkys/oboete/releases/tag/0.2.8
---
 pkgs/by-name/ob/oboete/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ob/oboete/package.nix b/pkgs/by-name/ob/oboete/package.nix
index 4fb7ab93a196..42f5ebe6d83d 100644
--- a/pkgs/by-name/ob/oboete/package.nix
+++ b/pkgs/by-name/ob/oboete/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oboete";
-  version = "0.2.7";
+  version = "0.2.8";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mariinkys";
     repo = "oboete";
     tag = finalAttrs.version;
-    hash = "sha256-SXwJrr6geEc04rdvmLdT74DcUHaZxlKMlpDQIjHT8ck=";
+    hash = "sha256-cOsFuFFRZD3XQeSEtOL0EdUmMiLBefj9mCV7IkMcmoI=";
   };
 
-  cargoHash = "sha256-VHeFTjKAaVqre4Ml9xsvMo5g1ehDgmbAF89X1AAvJtI=";
+  cargoHash = "sha256-36UnZny0xcFgeciQx/XG/2Ho/Jap2EDs+wFrGKlYpb4=";
 
   nativeBuildInputs = [
     libcosmicAppHook
