From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresty: 1.31.1.1 -> 1.31.8.1
Date: Fri, 30 Oct 2026 03:24:39 +0000
Message-ID: <580795.patch.e57df21ec865@nixpkgs.nixlore.dev>
In-Reply-To: <580795@nixpkgs.nixlore.dev>
References: <580795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580795/commits/e57df21ec8651bd0696e7be8b473099a006686de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/openresty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/openresty/default.nix b/pkgs/servers/http/openresty/default.nix
index 39a1d952de7a..1084bdefba4a 100644
--- a/pkgs/servers/http/openresty/default.nix
+++ b/pkgs/servers/http/openresty/default.nix
@@ -18,12 +18,12 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "openresty";
-  version = "1.31.1.1";
+  version = "1.31.8.1";
   nginxVersion = lib.concatStringsSep "." (lib.init (lib.splitString "." version));
 
   src = fetchurl {
     url = "https://openresty.org/download/openresty-${version}.tar.gz";
-    hash = "sha256-ZbeLqt0/CYQFXeib8T9KGTLlv+nDGTIDehNOorGgzkI=";
+    hash = "sha256-tWnGO0IPgKSshGby3v/nPtk6t2ACZTLgOcNlhAmpl/Q=";
   };
 
   # generic.nix applies fixPatch on top of every patch defined there.
