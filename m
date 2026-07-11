From: "emaiax" <emaiax@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iterm2: update to 3.6.11
Date: Sat, 11 Jul 2026 02:43:45 +0000
Message-ID: <540592.patch.7160dbcf24cf@nixpkgs.nixlore.dev>
In-Reply-To: <540592@nixpkgs.nixlore.dev>
References: <540592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540592/commits/7160dbcf24cfeadfce899e139288dbc61626faae
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 330cb67f2afb..de357b383dd7 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
-  version = "3.6.10";
+  version = "3.6.11";
 
   src = fetchzip {
     url = "https://iterm2.com/downloads/stable/iTerm2-${
       lib.replaceStrings [ "." ] [ "_" ] version
     }.zip";
-    hash = "sha256-igdExoh3d8EZBuKkqyNqF087jUISax07rSWG3eenUbw=";
+    hash = "sha256-01QKUiXtL4WCq174sT/A5+iqmXe8HZt/Vih02spVRRs=";
   };
 
   dontFixup = true;
