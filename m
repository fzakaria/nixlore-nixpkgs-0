From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: add nginx-lua to passthru.tests
Date: Mon, 13 Jul 2026 20:06:11 +0000
Message-ID: <541582.patch.c1904aff0e2d@nixpkgs.nixlore.dev>
In-Reply-To: <541582@nixpkgs.nixlore.dev>
References: <541582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541582/commits/c1904aff0e2d4021803c1ed7333259d229062a1b
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to add it in #535081
---
 pkgs/servers/http/nginx/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index 217cff7cff3f..9344a7310b45 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -288,6 +288,7 @@ stdenv.mkDerivation {
           nginx-etag-compression
           nginx-globalredirect
           nginx-http3
+          nginx-lua
           nginx-proxyprotocol
           nginx-pubhtml
           nginx-sso
