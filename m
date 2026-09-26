From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/51] paperclip: pin Home Manager declaration bridge
Date: Sat, 26 Sep 2026 21:00:48 +0000
Message-ID: <567242.patch.07f3572861eb@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/07f3572861eb320341db0c16996f733fd486e8b2
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index dd76f16ae861..61b12d903eb6 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -28,13 +28,13 @@
   wget,
 }:
 let
-  version = "0.3.1-unstable-2026-09-27";
+  version = "0.3.1-unstable-2026-09-28";
   # Draft packaging source. Replace with a paperclipai release before merging.
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "bcdfdd2ffbd28564c0d8b4e67624933c214c4d8f";
-    hash = "sha256-FkLonp88+PjyDgwrzDrRMtGuJv+oghgv3fe9nCCh3sI=";
+    rev = "8c0a08fdb2f1f212b81e7d1ea0b28294310643a8";
+    hash = "sha256-IKHe3yrVazjX0WD5S1jB0C/gzNfnhDMFCIiuN+pudCY=";
   };
   runtimePath = lib.makeBinPath [
     curl
