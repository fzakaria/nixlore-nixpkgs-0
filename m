From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nocasedict: 2.2.0 -> 2.3.0a0
Date: Tue, 16 Dec 2025 12:56:21 +0000
Message-ID: <471336.patch.e41251cd101e@nixpkgs.nixlore.dev>
In-Reply-To: <471336@nixpkgs.nixlore.dev>
References: <471336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471336/commits/e41251cd101ed43c2412e154e7ff902333affd6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nocasedict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nocasedict/default.nix b/pkgs/development/python-modules/nocasedict/default.nix
index 369e27f7442e..ce3542f92bcc 100644
--- a/pkgs/development/python-modules/nocasedict/default.nix
+++ b/pkgs/development/python-modules/nocasedict/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "nocasedict";
-  version = "2.2.0";
+  version = "2.3.0a0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pywbem";
     repo = "nocasedict";
     tag = version;
-    hash = "sha256-e3APYlmeoby0CGoEh4g6ZK27DwWi4EZdpwsRORxly+w=";
+    hash = "sha256-kdgrYm3w0HmSnKkSt/pfvir97phgsTj6AZ6Qaz6EjgE=";
   };
 
   build-system = [
