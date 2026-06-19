From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] luaPackages.telescope-nvim: scm-1-7d324792b7943e4aa16ad007212e6acc6f9fe335 -> scm-1-9377230aa5305d9e9aca4ed8dadf1070fb4aa9fc
Date: Fri, 19 Jun 2026 21:26:43 +0000
Message-ID: <533436.patch.9e02513a09a2@nixpkgs.nixlore.dev>
In-Reply-To: <533436@nixpkgs.nixlore.dev>
References: <533436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533436/commits/9e02513a09a2c242fe1669e3c5134aa1b44d53f6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 4f94479426a5..5dae95fb98c0 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -6034,8 +6034,8 @@ final: prev: {
       src = fetchFromGitHub {
         owner = "nvim-telescope";
         repo = "telescope.nvim";
-        rev = "7d324792b7943e4aa16ad007212e6acc6f9fe335";
-        hash = "sha256-+e/ijnuw0Zrj+zcfO2iRusukD4WHrgVC5reOTNk/04o=";
+        rev = "9377230aa5305d9e9aca4ed8dadf1070fb4aa9fc";
+        hash = "sha256-iFHYx+5Rf3ol7CjVLjqVu+VNjdGfeC8V8nS/1THO+cQ=";
       };
 
       disabled = lua.luaversion != "5.1";
