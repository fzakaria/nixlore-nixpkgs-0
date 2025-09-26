From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] luaPackages.gitsigns: update on 2025-09-26
Date: Fri, 26 Sep 2025 19:22:25 +0000
Message-ID: <446432.patch.cf84c1372b50@nixpkgs.nixlore.dev>
In-Reply-To: <446432@nixpkgs.nixlore.dev>
References: <446432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446432/commits/cf84c1372b50ebdba5c5a084ca453a6f9a2869ea
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/generated-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index e92b4e5cecbc..15bdbced3ba0 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -880,8 +880,8 @@ final: prev: {
       src = fetchFromGitHub {
         owner = "lewis6991";
         repo = "gitsigns.nvim";
-        rev = "f780609807eca1f783a36a8a31c30a48fbe150c5";
-        hash = "sha256-L5WbNiFUn014hThvGfb5r858O6iLOBhOQHfVUdIlFI4=";
+        rev = "23ae90a2a52fdc9b8c50dc61d6c30ebb18521343";
+        hash = "sha256-8VIW+tPttYTn2vqiYJCZ5ckqFEBGc38rkfla/puYPUQ=";
       };
 
       disabled = lua.luaversion != "5.1";
