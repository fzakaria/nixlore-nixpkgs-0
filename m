From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaver: 0.25.0 -> 0.25.1
Date: Wed, 29 Jul 2026 23:47:57 +0000
Message-ID: <547248.patch.f94b086d4797@nixpkgs.nixlore.dev>
In-Reply-To: <547248@nixpkgs.nixlore.dev>
References: <547248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547248/commits/f94b086d4797969a12b5be493c0f477a94b9a27d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weaver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/weaver/package.nix b/pkgs/by-name/we/weaver/package.nix
index 5ebe53de3f0c..9e89ad21ef75 100644
--- a/pkgs/by-name/we/weaver/package.nix
+++ b/pkgs/by-name/we/weaver/package.nix
@@ -19,16 +19,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "weaver";
-  version = "0.25.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "weaver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nzj195qaFoz4oSYl3LgkmaNee3ouH7pgAWb7rTVtiZs=";
+    hash = "sha256-riGqVAimpaAPRK281JFRJxxlneQKjT/0zvqK0vMNIWM=";
   };
 
-  cargoHash = "sha256-6w9/yypMFNLGFXIrcUvbYNk6KRZMdiq8pIjH1rz+i4k=";
+  cargoHash = "sha256-hWewiXx5+wL2DNPi+9nUJ5IXHzg1mxass2ASSnTEKk0=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
