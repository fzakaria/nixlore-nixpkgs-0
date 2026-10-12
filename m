From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfpm: 2.47.0 -> 2.48.0
Date: Mon, 12 Oct 2026 19:46:50 +0000
Message-ID: <573334.patch.b21830b7afe6@nixpkgs.nixlore.dev>
In-Reply-To: <573334@nixpkgs.nixlore.dev>
References: <573334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573334/commits/b21830b7afe613992d53c584b7f456f48929d5d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfpm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
index 1fab8eb455e6..9a5a831b21a2 100644
--- a/pkgs/by-name/nf/nfpm/package.nix
+++ b/pkgs/by-name/nf/nfpm/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nfpm";
-  version = "2.47.0";
+  version = "2.48.0";
 
   src = fetchFromGitHub {
     owner = "goreleaser";
     repo = "nfpm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-khdD5wrTP7YSqnV5qhyvIIbOtx//eE+wgDu5y7pQ+NY=";
+    hash = "sha256-LzDXS/FezVb8VAmoQbqVXkZCXOc+mV8i7PPN3+D7LPg=";
   };
 
-  vendorHash = "sha256-BXbT/WpLsythZc3JsMIjXlB+SbWv0HBS7tPRS1/tk4w=";
+  vendorHash = "sha256-QkmKBFTb94VJYVwdf4GMLDoR5Q76YEJM2DuxsueockQ=";
 
   ldflags = [
     "-s"
