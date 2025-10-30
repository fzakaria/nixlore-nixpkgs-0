From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.7-unstable-2025-10-26 -> 11.7-unstable-2025-10-29
Date: Thu, 30 Oct 2025 09:28:03 +0000
Message-ID: <456947.patch.8154527d3df2@nixpkgs.nixlore.dev>
In-Reply-To: <456947@nixpkgs.nixlore.dev>
References: <456947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456947/commits/8154527d3df2049b2cbb52390ddf63da92ba7324
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index f4f741529e75..c35856dd68ad 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.7-unstable-2025-10-26";
+  version = "11.7-unstable-2025-10-29";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "6fc94288ed46533527b1ddb24c3b162a9d0f7ab7";
-    hash = "sha256-kJhvgZ/GTSSplmY6bzHxHhtgukssepBsSWD7kwXwnps=";
+    rev = "cb3da9a414401e447066c6f2ccd4476c2da886ec";
+    hash = "sha256-RHYALNWKxQ5mgU/mvQVsVW87Efd+kxgIBkw7vOgwVAo=";
   };
 
   buildInputs =
