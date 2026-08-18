From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: 41.1.0 -> 41.2.0
Date: Tue, 18 Aug 2026 13:33:05 +0000
Message-ID: <553921.patch.19cc90473cf7@nixpkgs.nixlore.dev>
In-Reply-To: <553921@nixpkgs.nixlore.dev>
References: <553921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553921/commits/19cc90473cf7651c0278a08e0fb9337b9361bdd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rucio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index 08bf530cb291..5d93837b965c 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -40,13 +40,13 @@
 }:
 
 let
-  version = "41.1.0";
+  version = "41.2.0";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-7iIMow3PBwz7WoWRWVxu+pqkAqWPr1jSdnd0JZFy4t4=";
+    hash = "sha256-jXomZpAfWJUc3Jw6ZJH++e9XAhDE9pkL+610bKLDJGg=";
   };
 in
 buildPythonPackage {
