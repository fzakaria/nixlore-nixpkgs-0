From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zerofs: 2.3.5 -> 2.3.7
Date: Fri, 06 Nov 2026 21:43:41 +0000
Message-ID: <584168.patch.94bb6dc0f053@nixpkgs.nixlore.dev>
In-Reply-To: <584168@nixpkgs.nixlore.dev>
References: <584168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584168/commits/94bb6dc0f0533c31dd35c74514ae0db69931a1d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zerofs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zerofs/package.nix b/pkgs/by-name/ze/zerofs/package.nix
index 939a68c1b0d3..0bf69d99ea3c 100644
--- a/pkgs/by-name/ze/zerofs/package.nix
+++ b/pkgs/by-name/ze/zerofs/package.nix
@@ -14,18 +14,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zerofs";
-  version = "2.3.5";
+  version = "2.3.7";
 
   src = fetchFromGitHub {
     owner = "Barre";
     repo = "ZeroFS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uAXfq5LLnSv62IDX9H7j+XqAtOnyofzhkj2F3AY/lws=";
+    hash = "sha256-mkuDthJRZNkxzqDRuYF8AmDfkbqQ1HmKaVS829c85H8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/zerofs";
 
-  cargoHash = "sha256-djeu78G0T44mULNieHlC4Dx/Zdrwcyf9DXG1Ia9dTao=";
+  cargoHash = "sha256-R5xZFAPjYSRlDA5xTN3+hhBYZ/5tb+9yNvnvC71oaLY=";
 
   nativeBuildInputs = [
     cmake
