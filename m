From: "rokuroo" <mrakkakhairilazwar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/ra/raind/package.nix
Date: Fri, 28 Aug 2026 07:10:17 +0000
Message-ID: <557274.patch.368a0d2e91b6@nixpkgs.nixlore.dev>
In-Reply-To: <557274@nixpkgs.nixlore.dev>
References: <557274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557274/commits/368a0d2e91b6a97f2ddd0374eeee97416eb482a3
X-GitHub-Login: rokuroo171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/ra/raind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raind/package.nix b/pkgs/by-name/ra/raind/package.nix
index 62a98af6b716..33bb568a5f8f 100644
--- a/pkgs/by-name/ra/raind/package.nix
+++ b/pkgs/by-name/ra/raind/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "rokuroo171";
     repo = "raind";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-zH5RP1mCxLdyqcDLlMG8zwodsEsez2XePtiWO+m/ST4=";
   };
 
