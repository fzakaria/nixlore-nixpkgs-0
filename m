From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: 18.24.5 -> 18.24.6 https://github.com/atuinsh/atuin/releases/tag/v18.24.6
Date: Wed, 11 Nov 2026 03:04:57 +0000
Message-ID: <586535.patch.6773c32b1839@nixpkgs.nixlore.dev>
In-Reply-To: <586535@nixpkgs.nixlore.dev>
References: <586535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586535/commits/6773c32b183949cde19658063b62235774f28541
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index e52e0d58ceb7..20c9a8e0f588 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "atuin";
-  version = "18.24.5";
+  version = "18.24.6";
 
   src = fetchFromGitHub {
     owner = "atuinsh";
     repo = "atuin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cQmfUN+lrw4Z8LZ6XRYwq6utHCH+ockw81AdEYJ/oqA=";
+    hash = "sha256-4CBh/FcX5HxGUz2qqIDVstTGy343rX8sZucAzAQ6aqU=";
   };
 
-  cargoHash = "sha256-2ACFqpVZsEu+vmtpllGYvUDCghH6EbcRYMELs+EEx/g=";
+  cargoHash = "sha256-eB0HHlrHdttJB7DYo68c6hGeqAiMj/b9zS/9eZLw1hM=";
 
   # crates/atuin-common/src/secrets.rs sets a `REDACT_BUDGET` of 250ms for release builds
   # and 5s (which we increase to 30s here) for debug builds.
