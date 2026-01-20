From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seanime: 3.3.0 -> 3.3.1
Date: Tue, 20 Jan 2026 22:41:42 +0000
Message-ID: <482100.patch.24c1a6031cc5@nixpkgs.nixlore.dev>
In-Reply-To: <482100@nixpkgs.nixlore.dev>
References: <482100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482100/commits/24c1a6031cc5dc013ee9c792cf2303a026802725
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seanime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
index 08cfac41dc4f..ec390606490d 100644
--- a/pkgs/by-name/se/seanime/package.nix
+++ b/pkgs/by-name/se/seanime/package.nix
@@ -7,12 +7,12 @@
   ffmpeg,
 }:
 let
-  version = "3.3.0";
+  version = "3.3.1";
   src = fetchFromGitHub {
     owner = "5rahim";
     repo = "seanime";
     rev = "v${version}";
-    hash = "sha256-AsRbT4P4B8uWyCtoET14pqqXjkZraoPPih6waiuHVso=";
+    hash = "sha256-kK5f/71/LuBVNJLiMfPJsJjxvf6ZorGxtVwC9rX2MEk=";
   };
 
   seanime-web = buildNpmPackage {
