From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokrazy: 0-unstable-2026-11-28 -> 0-unstable-2026-12-03
Date: Tue, 08 Dec 2026 17:31:32 +0000
Message-ID: <599499.patch.8b4498518038@nixpkgs.nixlore.dev>
In-Reply-To: <599499@nixpkgs.nixlore.dev>
References: <599499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599499/commits/8b449851803846dc6e76ee9a0fa16ad2e9d3661b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index 6bdb664e381a..07948a9eac78 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gokrazy";
-  version = "0-unstable-2026-11-28";
+  version = "0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "b4ef2ac2af212632a9e6ca98f81802a346fd6f11";
-    hash = "sha256-XA9kMdfX1YRnXRQa2OgckUFuBVeKea+L55PE1GHbZM8=";
+    rev = "0f250056ba65aefcf3cb78b39e2c30e5d0925ba4";
+    hash = "sha256-Ju9Ap3m8EI95zb/R3vQvjhU4/8222V5TGYJdSXknnrQ=";
   };
 
-  vendorHash = "sha256-ybPt8ZhbBQ/MGVUc/gnwCEeD0UW4DiXj6LOw5WKprjc=";
+  vendorHash = "sha256-zd9jBCspfLFUhIHnOrqbuxGoJAIgDmBuQuLf3mSlSRg=";
 
   ldflags = [
     "-s"
