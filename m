From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apacheHttpd: 2.4.67 -> 2.4.68
Date: Mon, 08 Jun 2026 21:29:41 +0000
Message-ID: <529675.patch.e1e15083fc5b@nixpkgs.nixlore.dev>
In-Reply-To: <529675@nixpkgs.nixlore.dev>
References: <529675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529675/commits/e1e15083fc5b64c110e9d604fbb9b4129a2a2b49
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-49975
Fixes CVE-2026-48913
Fixes CVE-2026-44631
Fixes CVE-2026-44186
Fixes CVE-2026-44185
Fixes CVE-2026-44119
Fixes CVE-2026-43951
Fixes CVE-2026-42536
Fixes CVE-2026-42535
Fixes CVE-2026-34356
Fixes CVE-2026-34355
Fixes CVE-2026-29170
Fixes CVE-2026-29167

https://downloads.apache.org/httpd/CHANGES_2.4.68
---
 pkgs/servers/http/apache-httpd/2.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 81d4ea6199d5..3765a009d24a 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -33,11 +33,11 @@
 
 stdenv.mkDerivation rec {
   pname = "apache-httpd";
-  version = "2.4.67";
+  version = "2.4.68";
 
   src = fetchurl {
     url = "mirror://apache/httpd/httpd-${version}.tar.bz2";
-    hash = "sha256-Zs0gZjew1cRG+n2r51/gNSXaj7VYVYdsRiiM2IsTaqQ=";
+    hash = "sha256-aMdNTfOMJr7U372487rx61MvOHI1e+zBu6XRNva2PAY=";
   };
 
   patches = [
