From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cargo-auditable: 0.7.0 -> 0.7.1
Date: Sun, 21 Sep 2025 21:14:39 +0000
Message-ID: <445070.patch.b65c58337cc1@nixpkgs.nixlore.dev>
In-Reply-To: <445070@nixpkgs.nixlore.dev>
References: <445070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445070/commits/b65c58337cc15bcbeaf33ed34cf385e1d52b9741
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/cargo-auditable.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
index 480006bc79f5..fb1802afed60 100644
--- a/pkgs/development/compilers/rust/cargo-auditable.nix
+++ b/pkgs/development/compilers/rust/cargo-auditable.nix
@@ -10,18 +10,18 @@
 let
   args = rec {
     pname = "cargo-auditable";
-    version = "0.7.0";
+    version = "0.7.1";
 
     src = fetchFromGitHub {
       owner = "rust-secure-code";
       repo = "cargo-auditable";
       tag = "v${version}";
-      hash = "sha256-hFdG3LEPhk1UqlmWwFaHs9d2xyl6edb4WfOYgcE9/8I=";
+      hash = "sha256-t5il9CVhYZtmKrWxBoDpKZaGTPjpBO6Cotw0vuAthvc=";
     };
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit pname version src;
-      hash = "sha256-2dAlo+5rwzU2DxsbjBfri/lF6NFIvNeY7gx8we/5aQs=";
+      hash = "sha256-2ZbRANFMExILSUrrft2fRWjScy0kMreyQMtHWA7iRds=";
     };
 
     checkFlags = [
