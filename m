From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] audiobookshelf: add connor-grady as maintainer
Date: Sun, 18 Oct 2026 23:16:37 +0000
Message-ID: <575784.patch.bb0ec96452e3@nixpkgs.nixlore.dev>
In-Reply-To: <575784@nixpkgs.nixlore.dev>
References: <575784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575784/commits/bb0ec96452e3ea38b932d7bf3b6b47ed2809e6a1
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiobookshelf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/audiobookshelf/package.nix b/pkgs/by-name/au/audiobookshelf/package.nix
index aa50dfb8fbcc..056be15f745c 100644
--- a/pkgs/by-name/au/audiobookshelf/package.nix
+++ b/pkgs/by-name/au/audiobookshelf/package.nix
@@ -80,6 +80,7 @@ buildNpmPackage (finalAttrs: {
       jvanbruegge
       adamcstephens
       tebriel
+      connor-grady
     ];
     platforms = lib.platforms.linux;
     mainProgram = "audiobookshelf";
