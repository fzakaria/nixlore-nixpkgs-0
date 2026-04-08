From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-25.11] dnsdist: 1.9.10 -> 1.9.12
Date: Wed, 08 Apr 2026 08:02:00 +0000
Message-ID: <507809.patch.f6ab645f066c@nixpkgs.nixlore.dev>
In-Reply-To: <507809@nixpkgs.nixlore.dev>
References: <507809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507809/commits/f6ab645f066c8ae25d545abee992a72a5bb8724b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsdist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix
index 6eb249204cbf..4aedf8dc3eef 100644
--- a/pkgs/by-name/dn/dnsdist/package.nix
+++ b/pkgs/by-name/dn/dnsdist/package.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dnsdist";
-  version = "1.9.10";
+  version = "1.9.12";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/dnsdist-${version}.tar.bz2";
-    hash = "sha256-An3b3uaVxaWXKAV7/EHFsaaR+hx6XokniwnzVTJfvtY=";
+    hash = "sha256-2EbFLMe/xGQMPmancNZfYoh/8eX3TYAo9WDCUCYZj/s=";
   };
 
   patches = [
