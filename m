From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llhttp: 9.4.4 -> 9.5.0
Date: Thu, 03 Dec 2026 13:48:13 +0000
Message-ID: <597063.patch.964a63e21091@nixpkgs.nixlore.dev>
In-Reply-To: <597063@nixpkgs.nixlore.dev>
References: <597063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597063/commits/964a63e2109156f43a10611206abdce6eb5d49b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e7b2a73b511ef94e0aec282728b58e8c28dbf24)
---
 pkgs/by-name/ll/llhttp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/llhttp/package.nix b/pkgs/by-name/ll/llhttp/package.nix
index 963a07bc0625..f3b4a8309dca 100644
--- a/pkgs/by-name/ll/llhttp/package.nix
+++ b/pkgs/by-name/ll/llhttp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "llhttp";
-  version = "9.4.4";
+  version = "9.5.0";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "llhttp";
     tag = "release/v${finalAttrs.version}";
-    hash = "sha256-ZJVC37wbsZ7DbqtiaQqe1EVYTsR7tNxXUQT5L8rbACo=";
+    hash = "sha256-5wLmxEb7Ow+Se02Y3RHegQMhOSsMfpHGoH0XwqJaJRk=";
   };
 
   outputs = [
