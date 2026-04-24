From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: fix microphone recording
Date: Fri, 24 Apr 2026 14:42:31 +0000
Message-ID: <513101.patch.6c79af2994fd@nixpkgs.nixlore.dev>
In-Reply-To: <513101@nixpkgs.nixlore.dev>
References: <513101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513101/commits/6c79af2994fd26a6d165afa7e4be919fbc51e5df
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index a2eece5add07..2be745ea9674 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -187,6 +187,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   buildInputs = [
     qt6.qtbase
+    qt6.qtmultimedia
     qt6.qtsvg
     qt6.qtwebengine
   ]
