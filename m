From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] luajit_2_1: 2.1.1785763465 -> 2.1.1791890110
Date: Wed, 14 Oct 2026 03:35:09 +0000
Message-ID: <573867.patch.faeecddccf45@nixpkgs.nixlore.dev>
In-Reply-To: <573867@nixpkgs.nixlore.dev>
References: <573867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573867/commits/faeecddccf45ce613814bee152c5a09ebbc2e8c6
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/2.1.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/luajit/2.1.nix b/pkgs/development/interpreters/luajit/2.1.nix
index a227695f2cc4..0f6b1e21598c 100644
--- a/pkgs/development/interpreters/luajit/2.1.nix
+++ b/pkgs/development/interpreters/luajit/2.1.nix
@@ -8,13 +8,13 @@
 callPackage ./default.nix {
   # The patch version is the timestamp of the git commit,
   # obtain via `cat $(nix-build -A luajit_2_1.src)/.relver`
-  version = "2.1.1785763465";
+  version = "2.1.1791890110";
 
   src = fetchFromGitHub {
     owner = "LuaJIT";
     repo = "LuaJIT";
-    rev = "1edc3e52b67eaf6ce5f809be8e17d6862594b8bc";
-    hash = "sha256-mcOvVJ7AaoHrbEXxznpOkFoY7Kbd2aWMoOmyx5B4FIg=";
+    rev = "634daf2453559fd5e0ec282f3b7aedaa09e9f344";
+    hash = "sha256-vIT7ShP1cxxhZr9/vXcNsc0nhYzjncpzLFYXDG2Ff6I=";
   };
 
   inherit self passthruFun;
