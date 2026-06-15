From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libetpan: 1.10 -> 1.10.1
Date: Mon, 15 Jun 2026 05:22:20 +0000
Message-ID: <531883.patch.7ecbcdbc955c@nixpkgs.nixlore.dev>
In-Reply-To: <531883@nixpkgs.nixlore.dev>
References: <531883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531883/commits/7ecbcdbc955c65bebcfd6bd187d0f75840ed5493
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/dinhvh/libetpan/releases/tag/1.10.1
---
 pkgs/by-name/li/libetpan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libetpan/package.nix b/pkgs/by-name/li/libetpan/package.nix
index d266c7600ca8..829f9cdbdc6c 100644
--- a/pkgs/by-name/li/libetpan/package.nix
+++ b/pkgs/by-name/li/libetpan/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libetpan";
-  version = "1.10";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "dinhviethoa";
     repo = "libetpan";
     tag = finalAttrs.version;
-    hash = "sha256-dG1qsYv9W0l6LLMW+XnKtUunga3IGVxEy34Tnp+K99o=";
+    hash = "sha256-OBLGek7WYjiAiMMhycbx4eUy8d4XLF/B9p7GGO6LFHA=";
   };
 
   outputs = [
