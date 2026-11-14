From: "Arjan Schrijver" <github@anymore.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myx: 0.5.0 -> 0.6.0
Date: Sat, 14 Nov 2026 19:35:27 +0000
Message-ID: <588312.patch.b38b5912c4b7@nixpkgs.nixlore.dev>
In-Reply-To: <588312@nixpkgs.nixlore.dev>
References: <588312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588312/commits/b38b5912c4b7210f1e200380847986192ff5c3c5
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HaseebKhalid1507/Myx/compare/v0.5.0...v0.6.0

Changelog: https://github.com/HaseebKhalid1507/Myx/releases/tag/v0.6.0
---
 pkgs/by-name/my/myx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/myx/package.nix b/pkgs/by-name/my/myx/package.nix
index fae1541c67ce..59ed3b0e049f 100644
--- a/pkgs/by-name/my/myx/package.nix
+++ b/pkgs/by-name/my/myx/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "myx";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "HaseebKhalid1507";
     repo = "Myx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dOcQgiq+XHXEoMvQjjwKhJ4ciMDKYCAEWVxrLxlk8yA=";
+    hash = "sha256-qSOpK+k1Rw7yJvMhaG4LbG7bfTtkuBw6BCzN9UkGrGY=";
   };
 
-  cargoHash = "sha256-rA6s8yE2CTfR9in+NUnvDm/1+Zhs4u5eTe2QfSI/xK8=";
+  cargoHash = "sha256-InX9HtZI686ukKLfLp4qOOWGg6DdKVMv8LsBOYf8M+c=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config
