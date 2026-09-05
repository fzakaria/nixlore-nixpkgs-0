From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arsenik: 0.2.0 -> 0.3.0
Date: Sat, 05 Sep 2026 19:38:03 +0000
Message-ID: <560308.patch.145e80d97614@nixpkgs.nixlore.dev>
In-Reply-To: <560308@nixpkgs.nixlore.dev>
References: <560308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560308/commits/145e80d9761487f185d0bbe90571112ce3259f33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arsenik/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arsenik/package.nix b/pkgs/by-name/ar/arsenik/package.nix
index 216d1e350482..56765a390759 100644
--- a/pkgs/by-name/ar/arsenik/package.nix
+++ b/pkgs/by-name/ar/arsenik/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arsenik";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "OneDeadKey";
     repo = "arsenik";
     tag = finalAttrs.version;
-    hash = "sha256-qY+SRWvZoy3iwsoZbzN5+TVWNIe3WWXkUGu/9MT20AU=";
+    hash = "sha256-DqLbkK8vmPm62mt6z7pubbGRkolVqKWBkNAS47ffE+M=";
   };
 
   dontConfigure = true;
