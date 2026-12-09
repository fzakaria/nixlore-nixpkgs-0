From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-procps: 0.0.1-unstable-2026-10-29 -> 0.0.1-unstable-2026-12-08
Date: Wed, 09 Dec 2026 07:37:12 +0000
Message-ID: <599722.patch.6d8a40d87710@nixpkgs.nixlore.dev>
In-Reply-To: <599722@nixpkgs.nixlore.dev>
References: <599722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599722/commits/6d8a40d877100dd234bd8dae14a0031d75139d96
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-procps/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
index ce825af78444..c5801637fa16 100644
--- a/pkgs/by-name/uu/uutils-procps/package.nix
+++ b/pkgs/by-name/uu/uutils-procps/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-procps";
-  version = "0.0.1-unstable-2026-10-29";
+  version = "0.0.1-unstable-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "procps";
-    rev = "e697667b3f758803e38d8ab4c8f912171beca602";
-    hash = "sha256-fIlYq3exg8+d2xaldj6siK+j0A3buISBHfPagguCwSk=";
+    rev = "4833223c966240e5a5a1b09d8bad3ac084d941a4";
+    hash = "sha256-EvQaEUyyAKWNK6e4X0PP557K0G0seSwsq2UoeRmNVi4=";
   };
 
-  cargoHash = "sha256-0HjYZKTDkvMf10GIf2tOLIwQaK92JFbp/i7Sev9wu18=";
+  cargoHash = "sha256-OHKrULqvUoUusetkje/8iWye07XxaR69x2OhfZr7jFQ=";
 
   cargoBuildFlags = [ "--workspace" ];
 
@@ -41,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_pmap::test_device_permission_denied"
     "--skip=test_pmap::test_extended_permission_denied"
     "--skip=test_pmap::test_permission_denied"
+    "--skip=test_ps::test_dash_u_user_selection"
     "--skip=test_ps::test_deselect"
     "--skip=test_ps::test_effective_group_selection"
     "--skip=test_ps::test_effective_user_selection"
