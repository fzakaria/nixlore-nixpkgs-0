From: "penzboti" <penzboti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncspot: 1.5.0 -> 1.5.1
Date: Tue, 17 Nov 2026 18:58:35 +0000
Message-ID: <589614.patch.9053f2f9788d@nixpkgs.nixlore.dev>
In-Reply-To: <589614@nixpkgs.nixlore.dev>
References: <589614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589614/commits/9053f2f9788db62f8911edc9186eba40ed1ddaff
X-GitHub-Login: penzboti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncspot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/ncspot/package.nix b/pkgs/by-name/nc/ncspot/package.nix
index f51c262fbd99..c1b603d28e48 100644
--- a/pkgs/by-name/nc/ncspot/package.nix
+++ b/pkgs/by-name/nc/ncspot/package.nix
@@ -31,16 +31,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ncspot";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "hrkfdn";
     repo = "ncspot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1jCnehWP/5LybXmYkDdyhEu+jYuv2Yz2m3qcxDhbN/0=";
+    hash = "sha256-fR0CP06S6m8t7AwKfqbSym1CwQPhQuk37X1sTpmi8sI=";
   };
 
-  cargoHash = "sha256-GRCKX8nZgW2q6+U4Kw/I37tepSHNaTJjFNS/+fbELnQ=";
+  cargoHash = "sha256-a0ajUAB7SaIhGLJcyVa9irrd6ZhJTlXmgM2YR1X8440=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optional withClipboard python3;
 
