From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxes: 2.3.1 -> 2.3.2
Date: Sun, 30 Aug 2026 15:08:25 +0000
Message-ID: <558076.patch.dd5bac29a90c@nixpkgs.nixlore.dev>
In-Reply-To: <558076@nixpkgs.nixlore.dev>
References: <558076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558076/commits/dd5bac29a90c6fd1b87149e44790371d7f6ac734
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boxes/package.nix b/pkgs/by-name/bo/boxes/package.nix
index 2b8f92d52547..f3fbf55d5972 100644
--- a/pkgs/by-name/bo/boxes/package.nix
+++ b/pkgs/by-name/bo/boxes/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "boxes";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchFromGitHub {
     owner = "ascii-boxes";
     repo = "boxes";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-dvhb5KWBQt7g4n0ZTQMcJQljIfavV3g8i+P3PWB6Gwk=";
+    hash = "sha256-dkL5VYs6j9LzvhCLU4BEbiTDWJpW1vQrmLWQ40P3Yzo=";
   };
 
   # Building instructions:
