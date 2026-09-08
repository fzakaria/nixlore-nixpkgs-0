From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-lua: 0-unstable-2026-05-02 -> 0-unstable-2026-08-31
Date: Tue, 08 Sep 2026 17:25:18 +0000
Message-ID: <561334.patch.34002953f631@nixpkgs.nixlore.dev>
In-Reply-To: <561334@nixpkgs.nixlore.dev>
References: <561334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561334/commits/34002953f6317cb08f7abde0f56d3296efb18363
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-lua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-lua/package.nix b/pkgs/by-name/li/librime-lua/package.nix
index f4efe5380abb..ba0ff5cb9553 100644
--- a/pkgs/by-name/li/librime-lua/package.nix
+++ b/pkgs/by-name/li/librime-lua/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-lua";
-  version = "0-unstable-2026-05-02";
+  version = "0-unstable-2026-08-31";
 
   src = fetchFromGitHub {
     owner = "hchunhui";
     repo = "librime-lua";
-    rev = "ec52e48ea18f11af37717a01c337f853215cf70b";
-    hash = "sha256-ipqsYAqlt29dZlgynziCC4rHFDbXsD64KPkhXQiz8/w=";
+    rev = "ad1e4a6c98abf634dd34242a747f9b1d5d069fbe";
+    hash = "sha256-Zi5VyFyLk4n34+TEDvV2HEYQKL60mEiVVLFKb6hWFdE=";
   };
 
   propagatedBuildInputs = [ lua ];
