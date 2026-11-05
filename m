From: "emaiax" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iterm2: 3.7.4 -> 3.7.9
Date: Thu, 05 Nov 2026 22:47:26 +0000
Message-ID: <583810.patch.08b437ba277c@nixpkgs.nixlore.dev>
In-Reply-To: <583810@nixpkgs.nixlore.dev>
References: <583810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583810/commits/08b437ba277c51dbda7ead15daadeabbec3c4a45
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://iterm2.com/downloads.html
---
 pkgs/by-name/it/iterm2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 3bfb6c38b830..e71e4e5e9599 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
-  version = "3.7.4";
+  version = "3.7.9";
 
   src = fetchzip {
     url = "https://iterm2.com/downloads/stable/iTerm2-${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "sha256-H+6CTQZmQkuJRuk43DUlDxNox42j6Wj3YWOt28SAEyg=";
+    hash = "sha256-cCeHpz1vvu9mPEpl+blibXh2GhDiHmKMTRkiy0IB3UM=";
   };
 
   dontFixup = true;
