From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtz: 0.7.1 -> 0.10.0
Date: Sun, 19 Jul 2026 13:14:39 +0000
Message-ID: <543511.patch.ae439c7292c4@nixpkgs.nixlore.dev>
In-Reply-To: <543511@nixpkgs.nixlore.dev>
References: <543511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543511/commits/ae439c7292c43fb9e6f78b40dfbc587702c75a0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtz/package.nix b/pkgs/by-name/rt/rtz/package.nix
index 50e8cf1dafed..df831ae05da9 100644
--- a/pkgs/by-name/rt/rtz/package.nix
+++ b/pkgs/by-name/rt/rtz/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rtz";
-  version = "0.7.1";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "twitchax";
     repo = "rtz";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-V7N9NFIc/WWxLaahkjdS47Qj8sc3HRdKSkrBqi1ngA8=";
+    hash = "sha256-g72M7Iohq8S8m8kx7P+GER+QUOi7u2aFDi1H7JT4mZ8=";
   };
 
-  cargoHash = "sha256-Lm81Qnu3ZQw43fCcQOR63EV1aYXuPyR9Gy+F6BCiwUw=";
+  cargoHash = "sha256-rBXPS2y3XZFoxs9fvBKoJgFsSKRNQ8NJu+hvuc8axug=";
 
   nativeBuildInputs = [
     pkg-config
