From: "Stanislav Asunkin" <1353637+stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luajit_2_0: 2.0.1741557863 -> 2.0.1774896119
Date: Fri, 17 Apr 2026 19:18:23 +0000
Message-ID: <510988.patch.e5128054e623@nixpkgs.nixlore.dev>
In-Reply-To: <510988@nixpkgs.nixlore.dev>
References: <510988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510988/commits/e5128054e62315bc565ee6f21d0848b518d5f904
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/2.0.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/luajit/2.0.nix b/pkgs/development/interpreters/luajit/2.0.nix
index c0b55e875cae..b282891a0cb8 100644
--- a/pkgs/development/interpreters/luajit/2.0.nix
+++ b/pkgs/development/interpreters/luajit/2.0.nix
@@ -9,13 +9,13 @@
 callPackage ./default.nix {
   # The patch version is the timestamp of the git commit,
   # obtain via `cat $(nix-build -A luajit_2_0.src)/.relver`
-  version = "2.0.1741557863";
+  version = "2.0.1774896119";
 
   src = fetchFromGitHub {
     owner = "LuaJIT";
     repo = "LuaJIT";
-    rev = "85c3f2fb6f59276ebf07312859a69d6d5a897f62";
-    hash = "sha256-5UIZ650M/0W08iX1ajaHvDbNgjbzZJ1akVwNbiDUeyY=";
+    rev = "e4c7d8b38040518d42599eef8ddb5e67aa967a9c";
+    hash = "sha256-nioJxKo6msQQTP4skMEFDh6xD2cekOEXbMRFus73XuI=";
   };
 
   extraMeta = {
