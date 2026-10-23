From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wanderer: 0.21.0 -> 0.21.1
Date: Fri, 23 Oct 2026 08:24:31 +0000
Message-ID: <577709.patch.d5d9ef6730bc@nixpkgs.nixlore.dev>
In-Reply-To: <577709@nixpkgs.nixlore.dev>
References: <577709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577709/commits/d5d9ef6730bc7a0fb81532d96a22ab36da296a35
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wanderer/package.nix | 4 ++--
 pkgs/by-name/wa/wanderer/web.nix     | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wanderer/package.nix b/pkgs/by-name/wa/wanderer/package.nix
index d4216e14e0eb..3754385b36af 100644
--- a/pkgs/by-name/wa/wanderer/package.nix
+++ b/pkgs/by-name/wa/wanderer/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "wanderer";
-  version = "0.21.0";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "open-wanderer";
     repo = "wanderer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FaHWJwHpITt1AWVMykZNtPHXdmwpBVrkzzEBNQcwZRg=";
+    hash = "sha256-SFHSRDvGxNlnBLSNsHY3B83eQKuffIhTvvwUCYjsBiE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/db";
diff --git a/pkgs/by-name/wa/wanderer/web.nix b/pkgs/by-name/wa/wanderer/web.nix
index b32ab664f6ee..25f2ab3f968a 100644
--- a/pkgs/by-name/wa/wanderer/web.nix
+++ b/pkgs/by-name/wa/wanderer/web.nix
@@ -15,7 +15,7 @@ buildNpmPackage {
 
   sourceRoot = "${wanderer.src.name}/web";
 
-  npmDepsHash = "sha256-b+0dIq0lb6FbSvR/FutHUSU4Rvt72O/ddJ7ltvpOUVI=";
+  npmDepsHash = "sha256-Rqy1n60BX0qziMuDznSqz9KxEFa5Yz510npS9IZ3ZkM=";
   npmDepsFetcherVersion = 2;
 
   nativeBuildInputs = [ makeWrapper ];
