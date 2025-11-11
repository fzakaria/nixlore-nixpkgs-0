From: =?utf-8?q?Andr=C3=A9_Schr=C3=B6der?= <andre.schroeder@andresco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luajit_openresty: 2.1-20250826 -> 2.1-20251030
Date: Tue, 11 Nov 2025 02:02:53 +0000
Message-ID: <460543.patch.3b224d4b914a@nixpkgs.nixlore.dev>
In-Reply-To: <460543@nixpkgs.nixlore.dev>
References: <460543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460543/commits/3b224d4b914a4ae8e3115565bd50cbf7770f54de
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/openresty.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/luajit/openresty.nix b/pkgs/development/interpreters/luajit/openresty.nix
index c079cdbbd174..c8bf0cfd50e8 100644
--- a/pkgs/development/interpreters/luajit/openresty.nix
+++ b/pkgs/development/interpreters/luajit/openresty.nix
@@ -6,13 +6,13 @@
 }:
 
 callPackage ./default.nix rec {
-  version = "2.1-20250826";
+  version = "2.1-20251030";
 
   src = fetchFromGitHub {
     owner = "openresty";
     repo = "luajit2";
     rev = "v${version}";
-    hash = "sha256-fF3xgAy2IjFy4LdXPlk4RuX+IclOXaw3YR24wyMBNgM=";
+    hash = "sha256-SICmM+/dvp/36UAWAH0l7D938iFDimnoKBOjlOodrCY=";
   };
 
   inherit self passthruFun;
