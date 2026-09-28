From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iterm2: 3.6.10 -> 3.7.4
Date: Mon, 28 Sep 2026 16:18:50 +0000
Message-ID: <567932.patch.b3f90c49eb3a@nixpkgs.nixlore.dev>
In-Reply-To: <567932@nixpkgs.nixlore.dev>
References: <567932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567932/commits/b3f90c49eb3afd1d94d8672a1854eaa97d8daffe
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://iterm2.com/downloads.html
---
 pkgs/by-name/it/iterm2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 346b13595625..3bfb6c38b830 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
-  version = "3.6.10";
+  version = "3.7.4";
 
   src = fetchzip {
     url = "https://iterm2.com/downloads/stable/iTerm2-${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "sha256-igdExoh3d8EZBuKkqyNqF087jUISax07rSWG3eenUbw=";
+    hash = "sha256-H+6CTQZmQkuJRuk43DUlDxNox42j6Wj3YWOt28SAEyg=";
   };
 
   dontFixup = true;
