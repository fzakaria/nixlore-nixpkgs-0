From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-cve-search: 0.1.4 -> 0.2.1
Date: Tue, 17 Nov 2026 07:31:02 +0000
Message-ID: <589369.patch.b6d8962b15c7@nixpkgs.nixlore.dev>
In-Reply-To: <589369@nixpkgs.nixlore.dev>
References: <589369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589369/commits/b6d8962b15c7a4430483099b3a7820ba0bcfc684
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-cve-search/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-cve-search/package.nix b/pkgs/by-name/go/go-cve-search/package.nix
index cea8622b7ef1..ea9d7b504ae6 100644
--- a/pkgs/by-name/go/go-cve-search/package.nix
+++ b/pkgs/by-name/go/go-cve-search/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-cve-search";
-  version = "0.1.4";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "s-index";
     repo = "go-cve-search";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gx2No5XGflGY6TIU92gz9XrNDzd4NiSuxpbwxChlqWo=";
+    hash = "sha256-rgzUvqQ3Sra0rULB+DatCVsegaIO2LpQ4Ek95JxzvrM=";
   };
 
-  vendorHash = "sha256-QXYjLPrfIPcZE8UTcE1kR9QQIusR/rAJG+e/IQ4P0PU=";
+  vendorHash = null;
 
   # Tests requires network access
   doCheck = false;
