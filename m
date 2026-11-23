From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxStable: 1.30.7 -> 1.30.8
Date: Mon, 23 Nov 2026 16:01:21 +0000
Message-ID: <592172.patch.0fdb37c0f52a@nixpkgs.nixlore.dev>
In-Reply-To: <592172@nixpkgs.nixlore.dev>
References: <592172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592172/commits/0fdb37c0f52a5e5be5073d9bd9ef53ca7d7e1c0e
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nginx/nginx/releases/tag/release-1.30.8

fixes CVE-2026-132779

(cherry picked from commit cf00fffde572103c2415dfc2e0dbea0c09b0654f)
---
 pkgs/servers/http/nginx/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 42ac16483692..35c168998e79 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.30.7";
-  hash = "sha256-JWW1yDcFDpWPcPsPc8SOK8pFQq00n9NW9G+wxyYQvG4=";
+  version = "1.30.8";
+  hash = "sha256-+GcxStoy5xe5SZMIWWVsSKctxmV67FmNtYry+YpA4cE=";
 }
