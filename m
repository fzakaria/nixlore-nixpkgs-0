From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libansilove: 1.4.2 -> 1.4.3
Date: Wed, 21 Oct 2026 20:27:37 +0000
Message-ID: <576989.patch.89d2df14754c@nixpkgs.nixlore.dev>
In-Reply-To: <576989@nixpkgs.nixlore.dev>
References: <576989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576989/commits/89d2df14754cbcdb084bbdc9bf5552a45b935c16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libansilove/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libansilove/package.nix b/pkgs/by-name/li/libansilove/package.nix
index bd2e6e52cd60..98520e0accf7 100644
--- a/pkgs/by-name/li/libansilove/package.nix
+++ b/pkgs/by-name/li/libansilove/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libansilove";
-  version = "1.4.2";
+  version = "1.4.3";
 
   src = fetchFromGitHub {
     owner = "ansilove";
     repo = "libansilove";
     tag = finalAttrs.version;
-    hash = "sha256-kbQ7tbQbJ8zYhdbfiVZY26woyR4NNzqjCJ/5nrunlWs=";
+    hash = "sha256-UcpUrYZKZqCeq0+SxTFsgVogQms7yEI2ced9wRj1iMY=";
   };
 
   nativeBuildInputs = [
