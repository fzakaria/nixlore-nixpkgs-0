From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headsetcontrol: 4.2.0 -> 4.3.0
Date: Tue, 17 Nov 2026 02:27:33 +0000
Message-ID: <589287.patch.3c06a6e21e11@nixpkgs.nixlore.dev>
In-Reply-To: <589287@nixpkgs.nixlore.dev>
References: <589287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589287/commits/3c06a6e21e11a8d52db33063948d5e43edf8dcb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/headsetcontrol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/headsetcontrol/package.nix b/pkgs/by-name/he/headsetcontrol/package.nix
index 5760159b78b9..1067c0f1042b 100644
--- a/pkgs/by-name/he/headsetcontrol/package.nix
+++ b/pkgs/by-name/he/headsetcontrol/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "headsetcontrol";
-  version = "4.2.0";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "Sapd";
     repo = "HeadsetControl";
     rev = finalAttrs.version;
-    sha256 = "sha256-QwgH6w2CFRbH22Dc+MOdbtNZENbjf70XLhQ7D4DnhQc=";
+    sha256 = "sha256-+zr7ifvONp3l/gEa/UeB2ovziLcoE89Tqu9TZ+ChcDs=";
   };
 
   nativeBuildInputs = [
