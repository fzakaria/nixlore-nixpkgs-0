From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio-server: 3.9.1 -> 3.11.0
Date: Fri, 30 Oct 2026 15:35:43 +0000
Message-ID: <581018.patch.6d86e4fefcfc@nixpkgs.nixlore.dev>
In-Reply-To: <581018@nixpkgs.nixlore.dev>
References: <581018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581018/commits/6d86e4fefcfc019b2580c46738c1d701415bfa18
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio-server/package.nix | 8 ++++----
 pkgs/by-name/we/wealthfolio-server/update.sh   | 0
 2 files changed, 4 insertions(+), 4 deletions(-)
 mode change 100644 => 100755 pkgs/by-name/we/wealthfolio-server/update.sh

diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
index b2266801dda9..a6e8de47fa90 100644
--- a/pkgs/by-name/we/wealthfolio-server/package.nix
+++ b/pkgs/by-name/we/wealthfolio-server/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (
 
         pnpm = pnpm_10;
         fetcherVersion = 3;
-        hash = "sha256-1Oz+A+afc2AxSHKfVzMRAGrQvoYpa5TSTrMQjNiK/kw=";
+        hash = "sha256-R439wJLsUyynpRItoa+x4AbTD3KG4qEaDIWnmVHvsMk=";
       };
 
       nativeBuildInputs = [
@@ -57,18 +57,18 @@ rustPlatform.buildRustPackage (
     __structuredAttrs = true;
 
     pname = "wealthfolio-server";
-    version = "3.9.1";
+    version = "3.11.0";
 
     src = fetchFromGitHub {
       owner = "wealthfolio";
       repo = "wealthfolio";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-ozdNgUytQMWzPf7N+8x2boNC/GgxMmzGzAnioGW20VA=";
+      hash = "sha256-1caBvxUE4JRcRyHwyxfxVITF7QMWjWnnoIkkBXfUh0g=";
     };
 
     cargoRoot = ".";
     buildAndTestSubdir = "apps/server";
-    cargoHash = "sha256-skElXNXFcTwPv+rLKY90He8XLZfVrOJ8jYC4kL2vj9c=";
+    cargoHash = "sha256-zim5nmTBsxvZqU7iobPf5orM0MAJLoXq5rvNgeM8+LE=";
 
     env = {
       OPENSSL_NO_VENDOR = 1;
diff --git a/pkgs/by-name/we/wealthfolio-server/update.sh b/pkgs/by-name/we/wealthfolio-server/update.sh
old mode 100644
new mode 100755
