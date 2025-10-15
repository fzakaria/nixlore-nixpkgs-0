From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: 4.22.3 -> 4.22.5
Date: Wed, 15 Oct 2025 22:42:15 +0000
Message-ID: <452397.patch.63f870eaa28b@nixpkgs.nixlore.dev>
In-Reply-To: <452397@nixpkgs.nixlore.dev>
References: <452397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452397/commits/63f870eaa28b40d944b4b7615605bd2c88252e50
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.samba.org/samba/history/samba-4.22.3.html
https://www.samba.org/samba/history/samba-4.22.4.html
https://www.samba.org/samba/history/samba-4.22.5.html

Fixes: CVE-2025-9640, CVE-2025-10230
---
 pkgs/servers/samba/4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index a66ab9b3a9e9..4a84ca165693 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -79,11 +79,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "samba";
-  version = "4.22.3";
+  version = "4.22.5";
 
   src = fetchurl {
     url = "https://download.samba.org/pub/samba/stable/samba-${finalAttrs.version}.tar.gz";
-    hash = "sha256-j9cJJimjWW2TXNdWfZNJeflCcpGOw6/9DMgHk07PIro=";
+    hash = "sha256-2FZqFdPb/At3fR6Puy7umIoCTKnHhtysZd0QNHMHQA0=";
   };
 
   outputs = [
