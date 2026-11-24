From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfpm: 2.48.0 -> 2.49.0
Date: Tue, 24 Nov 2026 13:53:25 +0000
Message-ID: <592579.patch.abd5a4af706d@nixpkgs.nixlore.dev>
In-Reply-To: <592579@nixpkgs.nixlore.dev>
References: <592579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592579/commits/abd5a4af706d3bf8fef3155a50328904d5e81459
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfpm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
index 9a5a831b21a2..6a04e5e38551 100644
--- a/pkgs/by-name/nf/nfpm/package.nix
+++ b/pkgs/by-name/nf/nfpm/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nfpm";
-  version = "2.48.0";
+  version = "2.49.0";
 
   src = fetchFromGitHub {
     owner = "goreleaser";
     repo = "nfpm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LzDXS/FezVb8VAmoQbqVXkZCXOc+mV8i7PPN3+D7LPg=";
+    hash = "sha256-1gp6OfFe3wxuZD1NgDTJnoAktfIX/ohMJ8u+gOTL9T8=";
   };
 
-  vendorHash = "sha256-QkmKBFTb94VJYVwdf4GMLDoR5Q76YEJM2DuxsueockQ=";
+  vendorHash = "sha256-J9PdbngHNgnhv+s53/E5hY41Cn9BQzv1jAAO33+8rTA=";
 
   ldflags = [
     "-s"
