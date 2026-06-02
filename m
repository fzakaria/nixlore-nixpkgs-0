From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] system-syzygy: improve meta
Date: Tue, 02 Jun 2026 18:19:35 +0000
Message-ID: <527244.patch.6ea49afa8fab@nixpkgs.nixlore.dev>
In-Reply-To: <527244@nixpkgs.nixlore.dev>
References: <527244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527244/commits/6ea49afa8faba218c4d08c326ed8b7a1d30d76df
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-syzygy/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/system-syzygy/package.nix b/pkgs/by-name/sy/system-syzygy/package.nix
index 714532f17ee1..100ce2a6fe64 100644
--- a/pkgs/by-name/sy/system-syzygy/package.nix
+++ b/pkgs/by-name/sy/system-syzygy/package.nix
@@ -43,9 +43,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
-    description = "Story and a puzzle game, where you solve a variety of puzzle";
+    description = "Narrative meta-puzzle game in the style of The Fool's Errand";
+    longDescription = ''
+      System Syzygy is a story and a puzzle game, in the style of Cliff
+      Johnson's The Fool's Errand and 3 in Three, and of Andrew Plotkin's
+      System's Twilight.  By the end of the game, all the different puzzles and
+      pieces of the story come together into a single meta-puzzle.
+    '';
     mainProgram = "syzygy";
     homepage = "https://mdsteele.games/syzygy";
+    changelog = "https://github.com/mdsteele/syzygy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.marius851000 ];
   };
