From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-httpbin: 2.24.0 -> 2.25.0
Date: Mon, 27 Jul 2026 14:10:43 +0000
Message-ID: <546316.patch.ea586dcf6c9a@nixpkgs.nixlore.dev>
In-Reply-To: <546316@nixpkgs.nixlore.dev>
References: <546316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546316/commits/ea586dcf6c9ad3a9537cd7883f8bcd3b25a6594c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-httpbin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-httpbin/package.nix b/pkgs/by-name/go/go-httpbin/package.nix
index 9eec63378bac..7ea3c6d9bb76 100644
--- a/pkgs/by-name/go/go-httpbin/package.nix
+++ b/pkgs/by-name/go/go-httpbin/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-httpbin";
-  version = "2.24.0";
+  version = "2.25.0";
 
   src = fetchFromGitHub {
     owner = "mccutchen";
     repo = "go-httpbin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2cqPDWaPfIwPLYiZTb4daLbEgfaUeo9zlX8LfOfnfB8=";
+    hash = "sha256-uYY0aylcGdaHm5d3S6U7KXJ0PtPiCNFlJVOyJJcuQ5Q=";
   };
 
   vendorHash = null;
