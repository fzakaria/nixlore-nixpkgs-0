From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: 1.1.2 -> 1.1.2-13-fe778e
Date: Wed, 25 Feb 2026 17:47:08 +0000
Message-ID: <494098.patch.1d197701cdcd@nixpkgs.nixlore.dev>
In-Reply-To: <494098@nixpkgs.nixlore.dev>
References: <494098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494098/commits/1d197701cdcdff7cca00358a33b9553845f51bae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mill/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index 3f95a76c87fd..defa303cd82d 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -26,16 +26,16 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "mill";
-  version = "1.1.2";
+  version = "1.1.2-13-fe778e";
 
   src = fetchurl {
     url = "https://repo1.maven.org/maven2/com/lihaoyi/mill-dist-${suffix}/${version}/mill-dist-${suffix}-${version}.exe";
     sha256 =
       {
-        aarch64-darwin = "sha256-UiooqMbxceUepk4uJV8ZSL1o4VLeTZgWs3URQFXFmQs=";
-        x86_64-darwin = "sha256-EvIH0GHrdFtE5m6WqHAu7XDJn/8rElpmSxLrdCx5CKY=";
-        aarch64-linux = "sha256-Az/NCaFVrKANJvgIHx9QlW/fPyFVc4XiJ6BZr4ahfxk=";
-        x86_64-linux = "sha256-YhygFs8+ffOgoOSpggrYQ+xS19q8koYbN9UnozlLTPY=";
+        aarch64-darwin = "sha256-qFGlBqBXyqQsHFam2BgA8T+U4M05kXPbFYcmY3HqOyQ=";
+        x86_64-darwin = "sha256-CkoWWBQsG6XMs3+w0jvu2gubxbS97E7qza3xwTQbHYI=";
+        aarch64-linux = "sha256-IAHkQI5MNWin3A2NBrKhdL++UqiJRJ0JD2ZVqG2hFpA=";
+        x86_64-linux = "sha256-5JjIcFN7P4I3/bWwL211M+VqtyaiVIIygur0l2OjXZY=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
