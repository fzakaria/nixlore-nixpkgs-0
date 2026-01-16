From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnishPackages.*: fix meta
Date: Fri, 16 Jan 2026 21:14:30 +0000
Message-ID: <480815.patch.f57b06490dcd@nixpkgs.nixlore.dev>
In-Reply-To: <480815@nixpkgs.nixlore.dev>
References: <480815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480815/commits/f57b06490dcd2e9ed09e6a9e500e94e2dda0eb0f
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/varnish/digest.nix  | 2 +-
 pkgs/servers/varnish/dynamic.nix | 2 +-
 pkgs/servers/varnish/modules.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/varnish/digest.nix b/pkgs/servers/varnish/digest.nix
index 6a0603ec6f37..fcf4dde38249 100644
--- a/pkgs/servers/varnish/digest.nix
+++ b/pkgs/servers/varnish/digest.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Digest and HMAC vmod";
     homepage = "https://github.com/varnish/libvmod-digest";
-    inherit (varnish.meta) license platforms teams;
+    inherit (varnish.meta) license platforms;
   };
 }
diff --git a/pkgs/servers/varnish/dynamic.nix b/pkgs/servers/varnish/dynamic.nix
index 51563fa4012e..b366fb466efb 100644
--- a/pkgs/servers/varnish/dynamic.nix
+++ b/pkgs/servers/varnish/dynamic.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation {
   meta = {
     description = "Dynamic director similar to the DNS director from Varnish 3";
     homepage = "https://github.com/nigoroll/libvmod-dynamic";
-    inherit (varnish.meta) license platforms teams;
+    inherit (varnish.meta) license platforms;
   };
 }
diff --git a/pkgs/servers/varnish/modules.nix b/pkgs/servers/varnish/modules.nix
index 6d6f1cb81e56..fbbaea22e679 100644
--- a/pkgs/servers/varnish/modules.nix
+++ b/pkgs/servers/varnish/modules.nix
@@ -46,7 +46,7 @@ let
       meta = {
         description = "Collection of Varnish Cache modules (vmods) by Varnish Software";
         homepage = "https://github.com/varnish/varnish-modules";
-        inherit (varnish.meta) license platforms teams;
+        inherit (varnish.meta) license platforms;
       };
     };
 in
