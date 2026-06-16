From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscar64: remove useless attribute
Date: Tue, 16 Jun 2026 20:48:30 +0000
Message-ID: <532464.patch.be9e3297bea5@nixpkgs.nixlore.dev>
In-Reply-To: <532464@nixpkgs.nixlore.dev>
References: <532464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532464/commits/be9e3297bea56b75e8932114df63ddcd198e0dc0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar64/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/os/oscar64/package.nix b/pkgs/by-name/os/oscar64/package.nix
index 445b5ef07fde..b7d0af59b1ea 100644
--- a/pkgs/by-name/os/oscar64/package.nix
+++ b/pkgs/by-name/os/oscar64/package.nix
@@ -28,8 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     "prefix=$(out)"
   ];
 
-  buildTarget = "compiler";
-
   doCheck = true;
   checkTarget = "check";
 
