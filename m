From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] promptfoo: use tag to fetchFromGitHub
Date: Thu, 31 Jul 2025 15:04:29 +0000
Message-ID: <429871.patch.c488a10d0c61@nixpkgs.nixlore.dev>
In-Reply-To: <429871@nixpkgs.nixlore.dev>
References: <429871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429871/commits/c488a10d0c614ee8265e0e83a3e98f968f6b7861
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/promptfoo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix
index c5fa81c39edf..a5c9267e6ff7 100644
--- a/pkgs/by-name/pr/promptfoo/package.nix
+++ b/pkgs/by-name/pr/promptfoo/package.nix
@@ -11,7 +11,7 @@ buildNpmPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "promptfoo";
     repo = "promptfoo";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-sMBgjxPzG3SJ7RS4oTtOq7hJ1MYaKW3/6FF8Pn5l89c=";
   };
 
