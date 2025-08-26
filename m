From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime-music: 0.12.0-unstable-2024-01-06 -> 0.12.0
Date: Tue, 26 Aug 2025 14:24:11 +0000
Message-ID: <437126.patch.2281b0c135c6@nixpkgs.nixlore.dev>
In-Reply-To: <437126@nixpkgs.nixlore.dev>
References: <437126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437126/commits/2281b0c135c68c7add6eb7eee85899fcb821e205
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sublime-music/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sublime-music/package.nix b/pkgs/by-name/su/sublime-music/package.nix
index 9084a747b94e..bb857d1b3c24 100644
--- a/pkgs/by-name/su/sublime-music/package.nix
+++ b/pkgs/by-name/su/sublime-music/package.nix
@@ -18,7 +18,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "sublime-music";
-  version = "0.12.0-unstable-2024-01-06";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
