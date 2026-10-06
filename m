From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apacheHttpdPackages.mod_fastcgi: add license
Date: Tue, 06 Oct 2026 15:39:42 +0000
Message-ID: <570926.patch.e5c62d86e090@nixpkgs.nixlore.dev>
In-Reply-To: <570926@nixpkgs.nixlore.dev>
References: <570926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570926/commits/e5c62d86e090c1d4b25b1b49904968b7366616f9
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/apache-modules/mod_fastcgi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
index d2f6a7ae3bb5..1a49261eab92 100644
--- a/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_fastcgi/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/FastCGI-Archives/mod_fastcgi";
     description = "Provide support for the FastCGI protocol";
+    license = lib.licenses.unfreeRedistributable;
 
     longDescription = ''
       mod_fastcgi is a module for the Apache web server that enables
