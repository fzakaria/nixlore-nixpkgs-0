From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gomodel: 0.2.1 -> 0.2.2
Date: Sat, 10 Oct 2026 10:47:13 +0000
Message-ID: <572448.patch.ff2f940552d9@nixpkgs.nixlore.dev>
In-Reply-To: <572448@nixpkgs.nixlore.dev>
References: <572448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572448/commits/ff2f940552d901563c1cf6fc9bd297b72175d962
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the source and vendor hashes for the new release.

Upstream highlights:
- new: per-virtual-model request parameters, cross-replica rate
  limiting, opt-in response cache partitioning by user path, shared MCP
  sessions resumable on any replica, billable provider flag
- fixes: semantic cache key now covers every output-shaping field,
  provider routes survive credential replacement, failed model discovery
  no longer trips the circuit breaker

The dashboard dependency tree is unchanged between the two releases,
so the npmDeps hash is kept.
---
 pkgs/by-name/go/gomodel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomodel/package.nix b/pkgs/by-name/go/gomodel/package.nix
index dcc488e9a64e..569f6b36352f 100644
--- a/pkgs/by-name/go/gomodel/package.nix
+++ b/pkgs/by-name/go/gomodel/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gomodel";
-  version = "0.2.1";
+  version = "0.2.2";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGo127Module (finalAttrs: {
     owner = "ENTERPILOT";
     repo = "GoModel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J7bL7WaiqM+kL1/duoW5ZGsnzLloro8LjdrJgQ8/V1w=";
+    hash = "sha256-qFphvuwLpmVDFmnKUWhahrnr4kCA2v4VW+e9bJLaGsk=";
   };
 
-  vendorHash = "sha256-KtkO4tElOfeGbaF7NCMB3BZd1Dmo1s1XMh1w+gm+/y0=";
+  vendorHash = "sha256-U/HsU7S09Jl4M/fGLQyYCBqCwqrT0Z3tLTsIs9Vxsxc=";
   npmDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/web/dashboard";
     hash = "sha256-w/Q0PQeX3HmbRRZi3uT5slPVmY/H5Y1nVOeYtgCpRVE=";
