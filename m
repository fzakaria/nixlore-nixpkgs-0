From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] lutris: drop pcre
Date: Sun, 25 Oct 2026 16:50:19 +0000
Message-ID: <578893.patch.f94edf88b176@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893/commits/f94edf88b176f4eb54674a4513bfbce047982c09
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added TODO instead of marking as broken, as it may not even affect
anything at all?

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/lu/lutris/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index bb2b351b3c3c..602022f0d529 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -110,7 +110,7 @@ buildFHSEnv {
       orc
       nettle
       gmp
-      pcre
+      pcre2 # TODO: pcre2 is incorrect. This is supposed to be pcre1, but it has been dropped
       vulkan-loader
       zstd
 
