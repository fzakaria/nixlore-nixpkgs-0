From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coffeescript: 2.7.0 -> 2.7.1
Date: Sun, 25 Oct 2026 22:22:30 +0000
Message-ID: <578999.patch.c31da07237de@nixpkgs.nixlore.dev>
In-Reply-To: <578999@nixpkgs.nixlore.dev>
References: <578999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578999/commits/c31da07237de8e4aa5e7e391da7053e5314c7f5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coffeescript/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coffeescript/package.nix b/pkgs/by-name/co/coffeescript/package.nix
index 9cf6b39511d7..c87036aed5ac 100644
--- a/pkgs/by-name/co/coffeescript/package.nix
+++ b/pkgs/by-name/co/coffeescript/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "coffeescript";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "jashkenas";
     repo = "coffeescript";
     tag = version;
-    hash = "sha256-vr46LKICX61rFPCkZ3G+8gJykg+MO43YRJnZGM3RoY0=";
+    hash = "sha256-zcNSUDbieY3dhbSyw5SZCxvBp0o0qPJ/ISzKnZvlNwA=";
   };
 
-  npmDepsHash = "sha256-mCm31OwI3wjq8taKRQuEj4+IWVZO9Z5KuIDBf39lYoQ=";
+  npmDepsHash = "sha256-qOsCR+/amR80c+6QlUXK645dDQHHc2LKrYEeFC+Yc48=";
 
   env = {
     PUPPETEER_SKIP_DOWNLOAD = true;
