From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knot-resolver-manager_6: explain optional dependencies
Date: Sat, 28 Mar 2026 17:23:21 +0000
Message-ID: <504424.patch.d9ae0e158ead@nixpkgs.nixlore.dev>
In-Reply-To: <504424@nixpkgs.nixlore.dev>
References: <504424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504424/commits/d9ae0e158ead8ccadb1fe2eaf2442a8fc107dd2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41877bf65db22cb80d2493b3b1fe9fb902660f28)
---
 pkgs/by-name/kn/knot-resolver-manager_6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index e2c518e8c89e..1f4e03cc7e6d 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -41,10 +41,10 @@ python3Packages.buildPythonPackage {
     aiohttp
     jinja2
     pyyaml
-    prometheus-client
+    prometheus-client # optional, for prometheus metrics
     supervisor
     typing-extensions
-    watchdog
+    watchdog # optional, watching changes in files (TLS certs, RPZs)
   ];
 
   # set up (additional) Lua dependencies
