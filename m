From: "Gregory Presser" <gpress2222@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] mqtt-explorer: pin typescript to typescript_5
Date: Tue, 01 Sep 2026 19:10:28 +0000
Message-ID: <558890.patch.6e88497ba48a@nixpkgs.nixlore.dev>
In-Reply-To: <558890@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890/commits/6e88497ba48ab1ba2385831d743b0caf2d565fab
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mq/mqtt-explorer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mq/mqtt-explorer/package.nix b/pkgs/by-name/mq/mqtt-explorer/package.nix
index 8471ece5d4a7..9bf6c15190d7 100644
--- a/pkgs/by-name/mq/mqtt-explorer/package.nix
+++ b/pkgs/by-name/mq/mqtt-explorer/package.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   fetchYarnDeps,
   nodejs,
-  typescript,
+  typescript_5,
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     nodejs
     yarn
-    typescript
+    typescript_5
     fixup-yarn-lock
     makeWrapper
   ]
