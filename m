From: "Cyril Dettling" <cyril.dettling@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] aeroflare: apply review suggestion to use tag instead of rev
Date: Sun, 19 Jul 2026 18:01:40 +0000
Message-ID: <543567.patch.33a7fde3fd3f@nixpkgs.nixlore.dev>
In-Reply-To: <543567@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567/commits/33a7fde3fd3f292866c047f4808ac5f2f2e311f5
X-GitHub-Login: ItzEmoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/ae/aeroflare/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
index 2b6ab6a62035..3111adbced54 100644
--- a/pkgs/by-name/ae/aeroflare/package.nix
+++ b/pkgs/by-name/ae/aeroflare/package.nix
@@ -13,7 +13,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "itzemoji";
     repo = "aeroflare";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8R+9/1DNkQg/hS6Mpc9rswK+rUkUUJpWYWfkThRLMJE=";
   };
 
