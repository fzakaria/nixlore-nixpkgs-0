From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufmt: 0-unstable-2026-09-03 -> 0-unstable-2026-09-20
Date: Mon, 21 Sep 2026 18:07:03 +0000
Message-ID: <565616.patch.70e57dd47ace@nixpkgs.nixlore.dev>
In-Reply-To: <565616@nixpkgs.nixlore.dev>
References: <565616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565616/commits/70e57dd47aced8ce01393c3eed64dd8fbfe5359f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index 487f44d4281a..6837edee4584 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -7,13 +7,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "nufmt";
-  version = "0-unstable-2026-09-03";
+  version = "0-unstable-2026-09-20";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nufmt";
-    rev = "08f332ba7abe915575dd0588e7a528a774906b92";
-    hash = "sha256-klrQf+myTOUt4NwyF7T/8e01O1+fe7UeNgd6pQBE14g=";
+    rev = "24023665d1c2661addb22dce384b53d4a839727f";
+    hash = "sha256-fumCEOV8HRRQooolXc+C37WAXXZy1TJ40Mt6DtVLYE4=";
   };
 
   nativeBuildInputs = [
