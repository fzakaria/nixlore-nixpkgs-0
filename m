From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsdist: 1.9.12 -> 1.9.14
Date: Thu, 23 Apr 2026 17:34:44 +0000
Message-ID: <512846.patch.c991a26eb324@nixpkgs.nixlore.dev>
In-Reply-To: <512846@nixpkgs.nixlore.dev>
References: <512846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512846/commits/c991a26eb324d3ce524a736b6b9f786505306714
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnsdist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsdist/package.nix b/pkgs/by-name/dn/dnsdist/package.nix
index 4aedf8dc3eef..6f507b3b24f9 100644
--- a/pkgs/by-name/dn/dnsdist/package.nix
+++ b/pkgs/by-name/dn/dnsdist/package.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation rec {
   pname = "dnsdist";
-  version = "1.9.12";
+  version = "1.9.14";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/dnsdist-${version}.tar.bz2";
-    hash = "sha256-2EbFLMe/xGQMPmancNZfYoh/8eX3TYAo9WDCUCYZj/s=";
+    hash = "sha256-cggdRz7Dv9a67ep6oRQLdCOKC63qh/NQANMFnb5NbXY=";
   };
 
   patches = [
