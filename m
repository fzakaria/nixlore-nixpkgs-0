From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add p7zip as dependency to allow Unity Hub to extract Windows Build Support
Date: Sat, 06 Jun 2026 21:15:23 +0000
Message-ID: <528946.patch.64d35c887656@nixpkgs.nixlore.dev>
In-Reply-To: <528946@nixpkgs.nixlore.dev>
References: <528946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528946/commits/64d35c8876568411cdac6333cdd3390af2b28fbd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 138757acab4243cd6c5a76d3c5e1789dbf0e89eb)
---
 pkgs/by-name/un/unityhub/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 029119029240..6f4b55e58262 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
         # Unity Hub binary dependencies
         libxrandr
         xdg-utils
+        p7zip
 
         # GTK filepicker
         gsettings-desktop-schemas
