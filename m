From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] luaPackages.telescope-nvim: scm-1-40aedd8a68c78a656a10a8d62d80c54af59420fb -> scm-1-1e1bab730218eaf97fce743be3f56e51075928ac
Date: Tue, 10 Nov 2026 21:12:38 +0000
Message-ID: <586407.patch.d846157c2ea0@nixpkgs.nixlore.dev>
In-Reply-To: <586407@nixpkgs.nixlore.dev>
References: <586407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586407/commits/d846157c2ea09db2bce1385bb12b59b6b885654a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index d115d096967d..fea22fef9ca4 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6363,8 +6363,8 @@ final: prev: {
       src = fetchFromGitHub {
         owner = "nvim-telescope";
         repo = "telescope.nvim";
-        rev = "40aedd8a68c78a656a10a8d62d80c54af59420fb";
-        hash = "sha256-Ci7D8aTUhh9DwwHvEV8Pndma8b/iwylUcoDKrIKVYN4=";
+        rev = "1e1bab730218eaf97fce743be3f56e51075928ac";
+        hash = "sha256-BuUst7wheKSL9dJztoB2zU1EFc90Q3YwdBCCNuNjF9c=";
       };
 
       disabled = lua.luaversion != "5.1";
