From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraop: 0-unstable-2026-02-20 -> 0-unstable-2026-03-23
Date: Tue, 16 Jun 2026 15:55:43 +0000
Message-ID: <532361.patch.b275cdb45706@nixpkgs.nixlore.dev>
In-Reply-To: <532361@nixpkgs.nixlore.dev>
References: <532361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532361/commits/b275cdb45706b7f9d048c20796a5075bdad3bf33
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libraop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libraop/package.nix b/pkgs/by-name/li/libraop/package.nix
index 580213bc0865..5f313af3c055 100644
--- a/pkgs/by-name/li/libraop/package.nix
+++ b/pkgs/by-name/li/libraop/package.nix
@@ -16,16 +16,16 @@ let
 in
 stdenv.mkDerivation {
   pname = "libraop";
-  version = "0-unstable-2026-02-20";
+  version = "0-unstable-2026-03-23";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "libraop";
     # we try to closely match the commit used in the last music-assistant release from
     # https://github.com/music-assistant/server/tree/stable/music_assistant/providers/airplay/bin
-    rev = "df3c055674c147eeaa9307b7d554b9d46ed6418a";
+    rev = "556d89ee4ae4422a4d15e6e16401e2656d830aa4";
     fetchSubmodules = true;
-    hash = "sha256-zD1DggBQjbiD7B/u0hmogXj8NhrzYgVXMyzvHkaM4Hg=";
+    hash = "sha256-UENKsUGom549CINKU2fg9Uptk7YzXeWfKG+94dVq+2A=";
   };
 
   patches = [
