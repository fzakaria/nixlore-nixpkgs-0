From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wivrn: enable building debug information
Date: Thu, 27 Aug 2026 13:17:09 +0000
Message-ID: <557049.patch.893201e8a7d4@nixpkgs.nixlore.dev>
In-Reply-To: <557049@nixpkgs.nixlore.dev>
References: <557049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557049/commits/893201e8a7d4b63fd1c9e5a050a9de288524b2c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d84278364f097eb170070e5a5fca98cccfaa287)
---
 pkgs/by-name/wi/wivrn/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 6f6171c1834b..afe0bd5fb98d 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -177,6 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   dontWrapQtApps = true;
+  separateDebugInfo = true;
 
   preFixup = lib.optional (!clientLibOnly) ''
     wrapProgram "$out/bin/wivrn-server" \
