From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libev: Add meta.homepage
Date: Fri, 01 May 2026 11:48:50 +0000
Message-ID: <515394.patch.e1564fe25d35@nixpkgs.nixlore.dev>
In-Reply-To: <515394@nixpkgs.nixlore.dev>
References: <515394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515394/commits/e1564fe25d354effaae312d9ce4b5a667853fa76
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m adding a meta.homepage value to libev in order to make it easier to
find libev’s homepage. I recently tried to use
<https://search.nixos.org> in order to find libev’s homepage, but that
didn’t work because libev did not have a meta.homepage value. This
change fixes that issue.
---
 pkgs/by-name/li/libev/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libev/package.nix b/pkgs/by-name/li/libev/package.nix
index cc7cc7047374..e51b04890ee6 100644
--- a/pkgs/by-name/li/libev/package.nix
+++ b/pkgs/by-name/li/libev/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "High-performance event loop/event model with lots of features";
+    homepage = "https://software.schmorp.de/pkg/libev.html";
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.all;
     license = lib.licenses.bsd2; # or GPL2+
