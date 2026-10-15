From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] profanity: 0.18.2 -> 0.19.0
Date: Thu, 15 Oct 2026 15:47:06 +0000
Message-ID: <574512.patch.6b4d5f09eafe@nixpkgs.nixlore.dev>
In-Reply-To: <574512@nixpkgs.nixlore.dev>
References: <574512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574512/commits/6b4d5f09eafe9b2ffcb8faa6a3f5a6978338de66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/profanity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/profanity/package.nix b/pkgs/by-name/pr/profanity/package.nix
index 8a32a834fe0c..78bf937a429e 100644
--- a/pkgs/by-name/pr/profanity/package.nix
+++ b/pkgs/by-name/pr/profanity/package.nix
@@ -52,13 +52,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "profanity";
-  version = "0.18.2";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "profanity-im";
     repo = "profanity";
     tag = finalAttrs.version;
-    hash = "sha256-rPiYzG5KvJyKt7b99AImmO6wTYxZPFcf/6Xhz8SrgIo=";
+    hash = "sha256-3mVUlWnDyP7yHsKowhWSz/eHpSsjGa2ZlUfY+O9IWpY=";
   };
 
   enableParallelBuilding = true;
