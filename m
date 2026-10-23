From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-httpbin: 2.25.0 -> 2.26.0
Date: Fri, 23 Oct 2026 20:10:01 +0000
Message-ID: <578022.patch.d09f5d9aaf3a@nixpkgs.nixlore.dev>
In-Reply-To: <578022@nixpkgs.nixlore.dev>
References: <578022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578022/commits/d09f5d9aaf3a9896aa86e421b5c0a82f025b3edb
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-httpbin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-httpbin/package.nix b/pkgs/by-name/go/go-httpbin/package.nix
index 7ea3c6d9bb76..c51d5e462ccc 100644
--- a/pkgs/by-name/go/go-httpbin/package.nix
+++ b/pkgs/by-name/go/go-httpbin/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-httpbin";
-  version = "2.25.0";
+  version = "2.26.0";
 
   src = fetchFromGitHub {
     owner = "mccutchen";
     repo = "go-httpbin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uYY0aylcGdaHm5d3S6U7KXJ0PtPiCNFlJVOyJJcuQ5Q=";
+    hash = "sha256-c1j7DtWCxHZjtwcqzjjad0LreCBbCg/iZYBjh3uFn/4=";
   };
 
   vendorHash = null;
