From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abuild: 3.17.0 -> 3.18.0
Date: Mon, 23 Nov 2026 09:20:06 +0000
Message-ID: <592038.patch.56da80c5c7f6@nixpkgs.nixlore.dev>
In-Reply-To: <592038@nixpkgs.nixlore.dev>
References: <592038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592038/commits/56da80c5c7f62a844fd780d15c41ed2b632ca14f
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.alpinelinux.org/alpine/abuild/-/compare/3.17.0...3.18.0
---
 pkgs/by-name/ab/abuild/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ab/abuild/package.nix b/pkgs/by-name/ab/abuild/package.nix
index d5eb80d3ccfa..a70b4a0a25db 100644
--- a/pkgs/by-name/ab/abuild/package.nix
+++ b/pkgs/by-name/ab/abuild/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abuild";
-  version = "3.17.0";
+  version = "3.18.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.alpinelinux.org";
     owner = "alpine";
     repo = "abuild";
     tag = finalAttrs.version;
-    hash = "sha256-CiKOvYEidpykufpEwZLvLys97VRhpEabiVEJ6NJexb4=";
+    hash = "sha256-CEmrIn9XDo8ZzCvGNnWWlHZ8B1Qpa2Oj0+lZjWC/tsg=";
   };
 
   buildInputs = [
