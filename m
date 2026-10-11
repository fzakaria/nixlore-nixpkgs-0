From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] triforce-lv2: 0.3.2 -> 0.4.0
Date: Sun, 11 Oct 2026 15:48:32 +0000
Message-ID: <572864.patch.e1771f5a5d2e@nixpkgs.nixlore.dev>
In-Reply-To: <572864@nixpkgs.nixlore.dev>
References: <572864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572864/commits/e1771f5a5d2e85a096c5a216d8ee4994ba32bf86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/triforce-lv2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/triforce-lv2/package.nix b/pkgs/by-name/tr/triforce-lv2/package.nix
index 9a6de99c530d..ad159e001e03 100644
--- a/pkgs/by-name/tr/triforce-lv2/package.nix
+++ b/pkgs/by-name/tr/triforce-lv2/package.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "triforce-lv2";
-  version = "0.3.2";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "chadmed";
     repo = "triforce";
     tag = finalAttrs.version;
-    hash = "sha256-f4i0S6UaVfs1CUeQRqo22PRgMNwYDNoMunHidI1XzBk=";
+    hash = "sha256-lW0uaGxL+umIAYrX6CBIV82QbKK6sCOcUThJbSDCMzg=";
   };
 
   postPatch = ''
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                      "target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType"
   '';
 
-  cargoHash = "sha256-2FC6wlFJkQryA/bcjF0GjrMQVb8hlUY+muFqPqShWss=";
+  cargoHash = "sha256-Gn+ywsOnYkNcfKn4AIj3yQI4ymNLFwxcS0+oiCgt2ik=";
 
   dontCargoInstall = true;
 
