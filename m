From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcal-sync: 9.2.1 -> 9.2.2
Date: Wed, 02 Dec 2026 04:44:03 +0000
Message-ID: <596424.patch.8ad0729935cb@nixpkgs.nixlore.dev>
In-Reply-To: <596424@nixpkgs.nixlore.dev>
References: <596424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596424/commits/8ad0729935cb7ae5b9d155818c7165f3098dea85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gcal-sync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gcal-sync/default.nix b/pkgs/development/python-modules/gcal-sync/default.nix
index 7fea8f455e8a..73e80bb87018 100644
--- a/pkgs/development/python-modules/gcal-sync/default.nix
+++ b/pkgs/development/python-modules/gcal-sync/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "gcal-sync";
-  version = "9.2.1";
+  version = "9.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = "gcal_sync";
     tag = version;
-    hash = "sha256-ruKDQoidcxG5sPEP+tdZqTeNee+1QT3TK3r443SVi7A=";
+    hash = "sha256-2bcPUo5c3AK65m7cHZhjAut49//+vAaQDFzcMXxrDlU=";
   };
 
   build-system = [ setuptools ];
