From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] go-httpbin: 2.23.1 -> 2.26.0
Date: Thu, 29 Oct 2026 01:01:28 +0000
Message-ID: <580329.patch.0517065daf1f@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/0517065daf1f9dae0540f6dd8a8f1e39e6482ef9
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d09f5d9aaf3a9896aa86e421b5c0a82f025b3edb)
---
 pkgs/by-name/go/go-httpbin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-httpbin/package.nix b/pkgs/by-name/go/go-httpbin/package.nix
index 9cf6540a13ce..c51d5e462ccc 100644
--- a/pkgs/by-name/go/go-httpbin/package.nix
+++ b/pkgs/by-name/go/go-httpbin/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-httpbin";
-  version = "2.23.1";
+  version = "2.26.0";
 
   src = fetchFromGitHub {
     owner = "mccutchen";
     repo = "go-httpbin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IB+uqCt5kb08z2O8ex/npMjXIpUX8BQoME57Dd1b/9w=";
+    hash = "sha256-c1j7DtWCxHZjtwcqzjjad0LreCBbCg/iZYBjh3uFn/4=";
   };
 
   vendorHash = null;
