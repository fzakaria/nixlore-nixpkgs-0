From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] untrunc-anthwlock: 0-unstable-2026-06-05 -> 0-unstable-2026-08-20
Date: Sat, 29 Aug 2026 14:04:36 +0000
Message-ID: <557705.patch.97fb76a2cc7c@nixpkgs.nixlore.dev>
In-Reply-To: <557705@nixpkgs.nixlore.dev>
References: <557705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557705/commits/97fb76a2cc7c875bdc9ed486bda19ab2977c154d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/untrunc-anthwlock/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/untrunc-anthwlock/package.nix b/pkgs/by-name/un/untrunc-anthwlock/package.nix
index 9a2323cd0c06..e4337ae1214e 100644
--- a/pkgs/by-name/un/untrunc-anthwlock/package.nix
+++ b/pkgs/by-name/un/untrunc-anthwlock/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "untrunc-anthwlock";
-  version = "0-unstable-2026-06-05";
+  version = "0-unstable-2026-08-20";
 
   src = fetchFromGitHub {
     owner = "anthwlock";
     repo = "untrunc";
-    rev = "a87f33aa36fb0e174eebad92434d2f9fc3a749da";
-    hash = "sha256-zF/HE+uToC7YJ59YrEdvb2GVByeAUiT05rxSIoBEJaA=";
+    rev = "9d86ec9ef2ffed1bf8131abe80742c0574db52b6";
+    hash = "sha256-0qAgQnTURKxoKsjx+VUK59lwdTycLZEW0RChhFGlSi8=";
   };
 
   nativeBuildInputs = [
