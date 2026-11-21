From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argc: 1.24.0 -> 1.25.0
Date: Sat, 21 Nov 2026 10:19:32 +0000
Message-ID: <591231.patch.15d2108cc02e@nixpkgs.nixlore.dev>
In-Reply-To: <591231@nixpkgs.nixlore.dev>
References: <591231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591231/commits/15d2108cc02ed94480524283b1a4139eb78f4244
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sigoden/argc/compare/v1.24.0...v1.25.0

Changelog: https://github.com/sigoden/argc/releases/tag/v1.25.0
---
 pkgs/by-name/ar/argc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index 590fc159bab1..8d56d35b0286 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -16,16 +16,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "argc";
-  version = "1.24.0";
+  version = "1.25.0";
 
   src = fetchFromGitHub {
     owner = "sigoden";
     repo = "argc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xgJIJUk9T7zUbr1MqN89mbt6IY4J4lG9uCzWrsmOW0Q=";
+    hash = "sha256-k/IBSRvtlzJPoCDRPqtFh+6NUay4Z7zQfq1EXuaPo7Q=";
   };
 
-  cargoHash = "sha256-5en2517Xgn+4FYeTcpj6m2ZN/MTItiu2g9g/UEJAEiw=";
+  cargoHash = "sha256-riBG8cES8paIoEcOt2gYxkBFMYW5YXA9rd3Ba/jfenE=";
 
   nativeBuildInputs = [ installShellFiles ] ++ lib.optional (!canExecuteHost) buildPackages.argc;
 
