From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-test-rs: 3.0.2 -> 3.1.0
Date: Sat, 28 Mar 2026 20:32:15 +0000
Message-ID: <504485.patch.fdbaa5c0b2b4@nixpkgs.nixlore.dev>
In-Reply-To: <504485@nixpkgs.nixlore.dev>
References: <504485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504485/commits/fdbaa5c0b2b4d5aa68a8de8ef70c8ce34ae40187
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/elm/packages/elm-test-rs/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-test-rs/default.nix b/pkgs/development/compilers/elm/packages/elm-test-rs/default.nix
index e01e18cd7418..1bb2a96e69c8 100644
--- a/pkgs/development/compilers/elm/packages/elm-test-rs/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-test-rs/default.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "elm-test-rs";
-  version = "3.0.2";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "mpizenberg";
     repo = "elm-test-rs";
     tag = "v${version}";
-    hash = "sha256-H9InR28T0PQjxqT99ojw8ey29tk79BPeXpkHL3VNnkU=";
+    hash = "sha256-Rp+yA2keuw2YRwMQeJEk5FANk6XB8ZWFNCj+7k19Y84=";
   };
 
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ openssl ];
 
-  cargoHash = "sha256-Y3hqSw8SyU9uVE9jBsLV9bL5KzaB9pw96Yqy3Dvh4QA=";
+  cargoHash = "sha256-sJaeTs7Hbys0j+QIT6Zm74E5M6J/zK43u4P8gSfS/jE=";
 
   # Tests perform networking and therefore can't work in sandbox
   doCheck = false;
