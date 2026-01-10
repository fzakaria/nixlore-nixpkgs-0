From: "ryu" <135518701+ryuryu333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bats: improve longDescription formatting
Date: Sat, 10 Jan 2026 13:20:08 +0000
Message-ID: <478728.patch.43cfd42b4d8e@nixpkgs.nixlore.dev>
In-Reply-To: <478728@nixpkgs.nixlore.dev>
References: <478728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478728/commits/43cfd42b4d8eadf2c2ee58fcfea17f930d4eae6f
X-GitHub-Login: ryuryu333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions to use markdown fenced code blocks for the usage example and bullet points for the library list.

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/ba/bats/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
index 8dfd6e1a2308..5396fb6ffa22 100644
--- a/pkgs/by-name/ba/bats/package.nix
+++ b/pkgs/by-name/ba/bats/package.nix
@@ -258,17 +258,18 @@ resholve.mkDerivation rec {
     longDescription = ''
       Bats can be extended with libraries. The available libraries are:
 
-        bats-assert
-        bats-file
-        bats-detik
-        bats-support
+      - `bats-assert`
+      - `bats-file`
+      - `bats-detik`
+      - `bats-support`
 
       An example of building this package with a few libraries:
-
-        bats.withLibraries (p: [
-          p.bats-assert
-          p.bats-support
-        ])
+      ```nix
+      bats.withLibraries (p: [
+        p.bats-assert
+        p.bats-support
+      ])
+      ```
     '';
     mainProgram = "bats";
     maintainers = with lib.maintainers; [ abathur ];
