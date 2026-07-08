From: "hexo27" <hexo27@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twitter-color-emoji: stop noto flags from being added
Date: Wed, 08 Jul 2026 07:06:51 +0000
Message-ID: <539487.patch.ae1a1b776623@nixpkgs.nixlore.dev>
In-Reply-To: <539487@nixpkgs.nixlore.dev>
References: <539487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539487/commits/ae1a1b7766231ed6caba57feb2dd1dfc10a435d8
X-GitHub-Login: hexo27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitter-color-emoji/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tw/twitter-color-emoji/package.nix b/pkgs/by-name/tw/twitter-color-emoji/package.nix
index af20f1ed186b..4fb554a41a18 100644
--- a/pkgs/by-name/tw/twitter-color-emoji/package.nix
+++ b/pkgs/by-name/tw/twitter-color-emoji/package.nix
@@ -68,6 +68,8 @@ stdenvNoCC.mkDerivation rec {
     "BODY_DIMENSIONS=76x72"
     # twemoji contains some codepoints noto doesn't like
     "BYPASS_SEQUENCE_CHECK=True"
+    # stop noto flags from being added
+    "FLAGS="
   ];
 
   enableParallelBuilding = true;
