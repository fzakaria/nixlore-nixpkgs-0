From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] varnish: migrate src to new url
Date: Tue, 24 Mar 2026 20:45:13 +0000
Message-ID: <503151.patch.23ed54540b07@nixpkgs.nixlore.dev>
In-Reply-To: <503151@nixpkgs.nixlore.dev>
References: <503151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503151/commits/23ed54540b071cc00bef6d7c8357a874d9010832
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56e140efc5a7fe4529b5010e529a3ee0bd7db912)
---
 pkgs/servers/varnish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index c96b9b11df59..8c0c71cd16fe 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -31,7 +31,7 @@ let
       inherit version;
 
       src = fetchurl {
-        url = "https://varnish-cache.org/_downloads/${pname}-${version}.tgz";
+        url = "https://vinyl-cache.org/_downloads/${pname}-${version}.tgz";
         inherit hash;
       };
 
