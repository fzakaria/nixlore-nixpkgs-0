From: "Alex Galvin" <alex.v.galvin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/42] backgroundremover: remove deprecated imagemagick syntax
Date: Fri, 22 May 2026 00:19:08 +0000
Message-ID: <522846.patch.a86d673f0e9f@nixpkgs.nixlore.dev>
In-Reply-To: <522846@nixpkgs.nixlore.dev>
References: <522846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522846/commits/a86d673f0e9fd3f884e3e8c44dc61890f07d7262
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backgroundremover/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index 6b59dea21ab1..d5960f27c741 100644
--- a/pkgs/by-name/ba/backgroundremover/package.nix
+++ b/pkgs/by-name/ba/backgroundremover/package.nix
@@ -91,7 +91,7 @@ let
               ];
             }
             ''
-              convert ${demoImage} input.png
+              magick ${demoImage} input.png
               export NUMBA_CACHE_DIR=$(mktemp -d)
               backgroundremover -i input.png -o $out
             '';
