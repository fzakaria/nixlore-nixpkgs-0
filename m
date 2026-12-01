From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mygui: unbreak on darwin
Date: Tue, 01 Dec 2026 19:14:35 +0000
Message-ID: <596225.patch.69a5a4c75577@nixpkgs.nixlore.dev>
In-Reply-To: <596225@nixpkgs.nixlore.dev>
References: <596225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596225/commits/69a5a4c755779a4d826bb287a3d2793fc64ecc49
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/my/mygui/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/my/mygui/package.nix b/pkgs/by-name/my/mygui/package.nix
index 11d724fafad1..4b98c1b69f80 100644
--- a/pkgs/by-name/my/mygui/package.nix
+++ b/pkgs/by-name/my/mygui/package.nix
@@ -78,8 +78,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ sigmasquadron ];
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-
-    # error: implicit instantiation of undefined template 'std::char_traits'
-    badPlatforms = lib.platforms.darwin;
   };
 })
