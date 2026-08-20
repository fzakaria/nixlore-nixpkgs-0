From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: notify Lua team on package changes
Date: Thu, 20 Aug 2026 18:32:46 +0000
Message-ID: <554777.patch.6216d71a46ee@nixpkgs.nixlore.dev>
In-Reply-To: <554777@nixpkgs.nixlore.dev>
References: <554777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554777/commits/6216d71a46eec4c5bac2b1f5bd85bc951877bb84
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cover Lua interpreters and the top-level package set so matching PRs
request review from @NixOS/lua.
---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 7f54633c4a9b..1cb0add3ef40 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -361,7 +361,10 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/applications/editors/kakoune     @philiptaron
 
 # LuaPackages
+/pkgs/development/interpreters/lua-5  @NixOS/lua
+/pkgs/development/interpreters/luajit @NixOS/lua
 /pkgs/development/lua-modules         @NixOS/lua
+/pkgs/top-level/lua-packages.nix      @NixOS/lua
 
 # Neovim
 /pkgs/applications/editors/neovim           @NixOS/neovim
