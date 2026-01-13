From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lilypond: set mainProgram
Date: Tue, 13 Jan 2026 01:13:38 +0000
Message-ID: <479541.patch.0431c965600d@nixpkgs.nixlore.dev>
In-Reply-To: <479541@nixpkgs.nixlore.dev>
References: <479541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479541/commits/0431c965600d39fcb5aa6b9f13b330e39e95b653
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/lilypond/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
index 9bd6351bd2b1..7d2e8c8a2d1d 100644
--- a/pkgs/misc/lilypond/default.nix
+++ b/pkgs/misc/lilypond/default.nix
@@ -142,6 +142,7 @@ stdenv.mkDerivation rec {
       yurrriq
     ];
     platforms = lib.platforms.all;
+    mainProgram = "lilypond";
   };
 
   FONTCONFIG_FILE = lib.optional stdenv.hostPlatform.isDarwin (makeFontsConf {
