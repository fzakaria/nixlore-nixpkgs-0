From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inotify: unstable-2020-08-27 -> 0.2.12
Date: Mon, 01 Sep 2025 06:59:33 +0000
Message-ID: <439090.patch.5ef110fac82d@nixpkgs.nixlore.dev>
In-Reply-To: <439090@nixpkgs.nixlore.dev>
References: <439090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439090/commits/5ef110fac82dea817cdc4d59d210f6b5b051cd51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inotify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
index b5e3fd5acff8..2f3434490d41 100644
--- a/pkgs/development/python-modules/inotify/default.nix
+++ b/pkgs/development/python-modules/inotify/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "inotify";
-  version = "unstable-2020-08-27";
+  version = "0.2.12";
   pyproject = true;
 
   src = fetchFromGitHub {
