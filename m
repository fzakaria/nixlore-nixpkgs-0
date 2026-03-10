From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnetfilter_conntrack: 1.1.0 -> 1.1.1
Date: Tue, 10 Mar 2026 21:45:27 +0000
Message-ID: <498645.patch.311b41b13fd0@nixpkgs.nixlore.dev>
In-Reply-To: <498645@nixpkgs.nixlore.dev>
References: <498645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498645/commits/311b41b13fd06966a2f97647a8183fc589102b18
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://git.netfilter.org/libnetfilter_conntrack/log/?h=libnetfilter_conntrack-1.1.1
---
 pkgs/by-name/li/libnetfilter_conntrack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnetfilter_conntrack/package.nix b/pkgs/by-name/li/libnetfilter_conntrack/package.nix
index 9512b19d00b3..dae5a93f664f 100644
--- a/pkgs/by-name/li/libnetfilter_conntrack/package.nix
+++ b/pkgs/by-name/li/libnetfilter_conntrack/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnetfilter_conntrack";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
     url = "https://netfilter.org/projects/libnetfilter_conntrack/files/libnetfilter_conntrack-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Z+3LTrgmwvjcmK8I2r/2jzs9D+b7fZ0Kwe5+zOD+aU4=";
+    hash = "sha256-dp0+r1f6T72wXdEoc7bLmlvnhE2JN+Iitkc4HUQoSCA=";
   };
 
   hardeningDisable = [ "trivialautovarinit" ];
