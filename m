From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wesnoth-devel: 1.19.29 -> 1.19.30
Date: Sun, 29 Nov 2026 20:24:40 +0000
Message-ID: <595206.patch.a66142738c24@nixpkgs.nixlore.dev>
In-Reply-To: <595206@nixpkgs.nixlore.dev>
References: <595206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595206/commits/a66142738c24e7bb93877a0bdb94b72138dec127
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wesnoth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index 433273b6f713..af511c0bc748 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -54,7 +54,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wesnoth${suffix}";
-  version = if enableDevel then "1.19.29" else "1.18.8";
+  version = if enableDevel then "1.19.30" else "1.18.8";
 
   src = fetchFromGitHub {
     owner = "wesnoth";
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash =
       if enableDevel then
-        "sha256-z2z0CZUMAwOiPgin69aEWXQkSqJHg9Y5pzSsTYUtSGo="
+        "sha256-t9BiHlAkjt1wdAudHpDOk+QbKfzzaZLwzbaPTqWQyeo="
       else
         "sha256-Tgp3y120j5nqoBrDo7D9C0FcVO3TH5lf+/SoCjR+ikc=";
   };
