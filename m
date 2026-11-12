From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wttrbar: 0.15.2 -> 0.15.3
Date: Thu, 12 Nov 2026 09:21:51 +0000
Message-ID: <587080.patch.79fefc0af3ae@nixpkgs.nixlore.dev>
In-Reply-To: <587080@nixpkgs.nixlore.dev>
References: <587080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587080/commits/79fefc0af3ae9adaf43a7c6c26ab7391e33c7a4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wttrbar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wt/wttrbar/package.nix b/pkgs/by-name/wt/wttrbar/package.nix
index be25ca6af83e..d1b2b478012c 100644
--- a/pkgs/by-name/wt/wttrbar/package.nix
+++ b/pkgs/by-name/wt/wttrbar/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wttrbar";
-  version = "0.15.2";
+  version = "0.15.3";
 
   src = fetchFromGitHub {
     owner = "bjesus";
     repo = "wttrbar";
     tag = finalAttrs.version;
-    hash = "sha256-6szEP8+/YDW5PurO10EhcSSjFoGEPAhB3fLH9PmnNbI=";
+    hash = "sha256-VAKx5FzVWZe3VFvkwya1K+2/IJaPjHy0SBNyWQq6GLI=";
   };
 
-  cargoHash = "sha256-2ilqS5X1fzQHhYE4zhQz8J2lDvhEIJwuYwqkfOcuuTw=";
+  cargoHash = "sha256-gsxVb/4CJzu18LIIhg0G6zf3U27HhsKa/NgZhbR0RL0=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl ];
