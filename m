From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd-mux-ctrl: use git URL instead of https
Date: Sun, 27 Sep 2026 22:14:14 +0000
Message-ID: <567673.patch.dd885ddf5b99@nixpkgs.nixlore.dev>
In-Reply-To: <567673@nixpkgs.nixlore.dev>
References: <567673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567673/commits/dd885ddf5b9934265722d7475513c73172ec0b90
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The https URL for git.tizen.org is throwing SSL errors.
---
 pkgs/by-name/sd/sd-mux-ctrl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sd-mux-ctrl/package.nix b/pkgs/by-name/sd/sd-mux-ctrl/package.nix
index ae11a7b078d5..3f6b51bf3092 100644
--- a/pkgs/by-name/sd/sd-mux-ctrl/package.nix
+++ b/pkgs/by-name/sd/sd-mux-ctrl/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   version = "2020-02-17";
 
   src = fetchgit {
-    url = "https://git.tizen.org/cgit/tools/testlab/sd-mux";
+    url = "git://git.tizen.org/tools/testlab/sd-mux";
     rev = "9dd189d973da64e033a0c5c2adb3d94b23153d94";
     hash = "sha256-b0uoxVPfSrqNt0wJoQho9jlpQQUjofgFm93P+UNFtDs=";
   };
