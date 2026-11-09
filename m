From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guesswidth: 0.6.0 -> 0.7.0
Date: Mon, 09 Nov 2026 05:59:44 +0000
Message-ID: <585272.patch.f94f9efd038f@nixpkgs.nixlore.dev>
In-Reply-To: <585272@nixpkgs.nixlore.dev>
References: <585272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585272/commits/f94f9efd038fd23a40a9c2dc5978704c96bfcddc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guesswidth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guesswidth/package.nix b/pkgs/by-name/gu/guesswidth/package.nix
index 59079ba2533b..7c9ea0d86456 100644
--- a/pkgs/by-name/gu/guesswidth/package.nix
+++ b/pkgs/by-name/gu/guesswidth/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "guesswidth";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "noborus";
     repo = "guesswidth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mrnn4ecsK7mA+M3gn47qYk2YEKzdo38dD7AYjdkHptY=";
+    hash = "sha256-GtlJPZXzLdnOaa/xwvrEGQYQKy6uiuebXzghNjVExRM=";
   };
 
   vendorHash = "sha256-pjGuBDiUPQpgxpCSnt0r2vueO7HzHrI0AvUKaL/fDUc=";
