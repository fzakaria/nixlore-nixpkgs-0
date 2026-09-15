From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-faster-whisper: 3.7.0 -> 3.8.1
Date: Tue, 15 Sep 2026 12:55:26 +0000
Message-ID: <563576.patch.c8c68267a8a4@nixpkgs.nixlore.dev>
In-Reply-To: <563576@nixpkgs.nixlore.dev>
References: <563576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563576/commits/c8c68267a8a47a95e33c84f1de79ec161e329e99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wy/wyoming-faster-whisper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
index d71a090404d9..41e394c44a41 100644
--- a/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
+++ b/pkgs/by-name/wy/wyoming-faster-whisper/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-faster-whisper";
-  version = "3.7.0";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming-faster-whisper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kzmE5v40gFQT2CjvuY2fQUZjjKFXOLqQTdeliJ9hILs=";
+    hash = "sha256-ciWOlcfYoA1/njH0k7oxgiJZYxRJpbAk6leWW9MFpg4=";
   };
 
   build-system = with python3Packages; [
