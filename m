From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naps2: 8.6.0 -> 8.6.1
Date: Sat, 21 Nov 2026 00:24:35 +0000
Message-ID: <591094.patch.13f399b43a40@nixpkgs.nixlore.dev>
In-Reply-To: <591094@nixpkgs.nixlore.dev>
References: <591094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591094/commits/13f399b43a4074f369aca45d029b9e56da8c0817
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/cyanfish/naps2/releases/tag/v8.6.1
---
 pkgs/by-name/na/naps2/deps.json   | 4 ++--
 pkgs/by-name/na/naps2/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/na/naps2/deps.json b/pkgs/by-name/na/naps2/deps.json
index aeff8faa27e3..826707f99cfe 100644
--- a/pkgs/by-name/na/naps2/deps.json
+++ b/pkgs/by-name/na/naps2/deps.json
@@ -221,8 +221,8 @@
   },
   {
     "pname": "NAPS2.Tesseract.Binaries",
-    "version": "1.4.0",
-    "hash": "sha256-cX+0nD7hLroL2pyRsB2mAErHLuG04B7fcm273BQpL5E="
+    "version": "1.5.0",
+    "hash": "sha256-H+7ZQkQFkn9G9k9xjewXWIPk8E3Q+wDHTj9OA+BJ6S4="
   },
   {
     "pname": "NAPS2.Wia",
diff --git a/pkgs/by-name/na/naps2/package.nix b/pkgs/by-name/na/naps2/package.nix
index 9588ec3f5e1f..cc41180053af 100644
--- a/pkgs/by-name/na/naps2/package.nix
+++ b/pkgs/by-name/na/naps2/package.nix
@@ -15,13 +15,13 @@
 
 buildDotnetModule rec {
   pname = "naps2";
-  version = "8.6.0";
+  version = "8.6.1";
 
   src = fetchFromGitHub {
     owner = "cyanfish";
     repo = "naps2";
     tag = "v${version}";
-    hash = "sha256-FPWup4pvtIpbP1EyKdQzLAx1On3G7xB3yi+/ksRGrfM=";
+    hash = "sha256-KsNexUrjm4x/9JuSm7CYmf94nJx5Mf9cX1e5Y4L0UBg=";
   };
 
   patches = [
