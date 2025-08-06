From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luaPackages.fzf-lua: update FIXME to reference issue
Date: Wed, 06 Aug 2025 03:07:29 +0000
Message-ID: <431337.patch.4c6593cd5e61@nixpkgs.nixlore.dev>
In-Reply-To: <431337@nixpkgs.nixlore.dev>
References: <431337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431337/commits/4c6593cd5e6137128da8dfa2250f004d06833641
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/overrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index ee9ff8cf33f0..cc1185c66c46 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -151,8 +151,8 @@ in
   });
 
   fzf-lua = prev.fzf-lua.overrideAttrs {
-    # FIXME: Darwin flaky tests
-    # address already in use on second test run
+    # FIXME: https://github.com/NixOS/nixpkgs/issues/431458
+    # fzf-lua throws `address already in use` on darwin
     # Previewer transient failure
     doCheck = !stdenv.hostPlatform.isDarwin;
     checkInputs = [
