From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.libknot: 3.6.0 -> 3.6.1
Date: Fri, 16 Oct 2026 07:05:05 +0000
Message-ID: <574735.patch.566b8488df10@nixpkgs.nixlore.dev>
In-Reply-To: <574735@nixpkgs.nixlore.dev>
References: <574735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574735/commits/566b8488df104d31867c67db04f33ea02b64f151
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libknot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libknot/default.nix b/pkgs/development/python-modules/libknot/default.nix
index c2cf8562df6a..a8f9d108b5af 100644
--- a/pkgs/development/python-modules/libknot/default.nix
+++ b/pkgs/development/python-modules/libknot/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "libknot";
-  version = "3.6.0";
+  version = "3.6.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YKC0FUtFc/XD4VasXTQhCni24V8hX5ZZLU1bhxecDIo=";
+    hash = "sha256-0iTXq6okscFIspG11yUNuZqubhZJQI8m8CPuJ0tW91U=";
   };
 
   postPatch = ''
