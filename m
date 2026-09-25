From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] python3Packages.pycurl: fix homepage
Date: Fri, 25 Sep 2026 22:02:52 +0000
Message-ID: <566979.patch.cf81f9e0cfb8@nixpkgs.nixlore.dev>
In-Reply-To: <566979@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979/commits/cf81f9e0cfb82fbb565c5b1571cdf4bd69ea316e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycurl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index c7c32e9e20d3..2ec4c2da4391 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -98,7 +98,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python Interface To The cURL library";
-    homepage = "http://pycurl.io/";
+    homepage = "https://pycurl.github.io/";
     changelog =
       "https://github.com/pycurl/pycurl/blob/REL_"
       + lib.replaceStrings [ "." ] [ "_" ] version
