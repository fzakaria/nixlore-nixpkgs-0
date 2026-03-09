From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knot-resolver-manager_6: explain optional dependencies
Date: Mon, 09 Mar 2026 22:53:23 +0000
Message-ID: <498379.patch.41877bf65db2@nixpkgs.nixlore.dev>
In-Reply-To: <498379@nixpkgs.nixlore.dev>
References: <498379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498379/commits/41877bf65db22cb80d2493b3b1fe9fb902660f28
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
