From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/52] openai-whisper: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:44 +0000
Message-ID: <514227.patch.8791eb2106c5@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/8791eb2106c546f180eb6c92ee480440b3bccd0c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0149ca1211ca..501772446e0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5742,7 +5742,7 @@ with pkgs;
 
   openai = with python3Packages; toPythonApplication openai;
 
-  openai-whisper = with python3.pkgs; toPythonApplication openai-whisper;
+  openai-whisper = with python3Packages; toPythonApplication openai-whisper;
 
   openocd-rp2040 = openocd.overrideAttrs (old: {
     pname = "openocd-rp2040";
