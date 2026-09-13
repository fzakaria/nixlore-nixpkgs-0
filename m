From: "itskopri" <vagelis.kpr@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxes: 2.3.1 -> 2.3.2
Date: Sun, 13 Sep 2026 03:51:38 +0000
Message-ID: <562766.patch.62b56ceb4435@nixpkgs.nixlore.dev>
In-Reply-To: <562766@nixpkgs.nixlore.dev>
References: <562766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562766/commits/62b56ceb4435f828d6c1280b5ce68c6f851efc3d
X-GitHub-Login: itskopri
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
