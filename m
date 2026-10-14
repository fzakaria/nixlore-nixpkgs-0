From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] luajit_2_0: 2.0.1774896119 -> 2.0.1791886455
Date: Wed, 14 Oct 2026 03:35:08 +0000
Message-ID: <573867.patch.4333c757633c@nixpkgs.nixlore.dev>
In-Reply-To: <573867@nixpkgs.nixlore.dev>
References: <573867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573867/commits/4333c757633c2fd96db2c7d982dbf4358e08248d
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/2.0.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
index b282891a0cb8..7a598e69bfa8 100644
--- a/pkgs/development/interpreters/luajit/2.0.nix
+++ b/pkgs/development/interpreters/luajit/2.0.nix
@@ -9,13 +9,13 @@
 callPackage ./default.nix {
   # The patch version is the timestamp of the git commit,
   # obtain via `cat $(nix-build -A luajit_2_0.src)/.relver`
-  version = "2.0.1774896119";
+  version = "2.0.1791886455";
 
   src = fetchFromGitHub {
     owner = "LuaJIT";
     repo = "LuaJIT";
-    rev = "e4c7d8b38040518d42599eef8ddb5e67aa967a9c";
-    hash = "sha256-nioJxKo6msQQTP4skMEFDh6xD2cekOEXbMRFus73XuI=";
+    rev = "acf8fcbd932a68d130fa3e3654e1b622e10fd6af";
+    hash = "sha256-nol/3bLNUf3H2O0zk13Pi2NPbsMdStNvxvGXoZHPWZc=";
   };
 
   extraMeta = {
