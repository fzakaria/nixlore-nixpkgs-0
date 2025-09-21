From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mitmproxy: unpin urwid
Date: Sun, 21 Sep 2025 09:01:22 +0000
Message-ID: <444912.patch.2095c71efcdd@nixpkgs.nixlore.dev>
In-Reply-To: <444912@nixpkgs.nixlore.dev>
References: <444912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444912/commits/2095c71efcdd82fac420910c206615b2f251dc95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 31fc2db49508..9715ad66ac9f 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = [
+    "urwid"
     "zstandard"
 
     # requested by maintainer
