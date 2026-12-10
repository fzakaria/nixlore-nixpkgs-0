From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfpm: 2.49.0 -> 2.49.1
Date: Thu, 10 Dec 2026 04:39:07 +0000
Message-ID: <600156.patch.b285c92255c9@nixpkgs.nixlore.dev>
In-Reply-To: <600156@nixpkgs.nixlore.dev>
References: <600156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600156/commits/b285c92255c98d179ca3a670eb689ef344eeb096
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfpm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
index 79f01684014b..c50432cca235 100644
--- a/pkgs/by-name/nf/nfpm/package.nix
+++ b/pkgs/by-name/nf/nfpm/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nfpm";
-  version = "2.49.0";
+  version = "2.49.1";
 
   src = fetchFromGitHub {
     owner = "goreleaser";
     repo = "nfpm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1gp6OfFe3wxuZD1NgDTJnoAktfIX/ohMJ8u+gOTL9T8=";
+    hash = "sha256-hbziinobX8usa6Rfzrf7tm/3qDj6PtUhife/C2/9zCM=";
   };
 
-  vendorHash = "sha256-J9PdbngHNgnhv+s53/E5hY41Cn9BQzv1jAAO33+8rTA=";
+  vendorHash = "sha256-Ov5Jb2O3IhOFhvADXqZ8Cq+HZ2KBH4dRvUwlQFNbQ5k=";
 
   ldflags = [
     "-s"
