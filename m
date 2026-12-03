From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rucio: 41.5.2 -> 42.0.0
Date: Thu, 03 Dec 2026 19:12:18 +0000
Message-ID: <597174.patch.317700e7602e@nixpkgs.nixlore.dev>
In-Reply-To: <597174@nixpkgs.nixlore.dev>
References: <597174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597174/commits/317700e7602e2a349ba2db7c1e723978605641fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rucio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rucio/default.nix b/pkgs/development/python-modules/rucio/default.nix
index e8c2634b4d67..bf836b0f56a4 100644
--- a/pkgs/development/python-modules/rucio/default.nix
+++ b/pkgs/development/python-modules/rucio/default.nix
@@ -39,13 +39,13 @@
 }:
 
 let
-  version = "41.5.2";
+  version = "42.0.0";
 
   src = fetchFromGitHub {
     owner = "rucio";
     repo = "rucio";
     tag = version;
-    hash = "sha256-d532/+JtW0mldo2gLi/ecSvdCsbWDaMGkKrOjLglSPY=";
+    hash = "sha256-Kob67neTCMjp5939GC+MrmHI7XrTHw8VZ0WYF9w/SwU=";
   };
 in
 buildPythonPackage {
