From: "backspace-phill" <mail@backspace-phill.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] janet: 1.41.2 -> 1.42.1
Date: Wed, 04 Nov 2026 17:39:15 +0000
Message-ID: <583252.patch.5bd4e72e95c8@nixpkgs.nixlore.dev>
In-Reply-To: <583252@nixpkgs.nixlore.dev>
References: <583252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583252/commits/5bd4e72e95c8c11e008362eb4df4fb5cbbefd1fa
X-GitHub-Login: backspace-phill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/janet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/janet/package.nix b/pkgs/by-name/ja/janet/package.nix
index 7426b92f3151..b3954132fbf1 100644
--- a/pkgs/by-name/ja/janet/package.nix
+++ b/pkgs/by-name/ja/janet/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "janet";
-  version = "1.41.2";
+  version = "1.42.1";
 
   src = fetchFromGitHub {
     owner = "janet-lang";
     repo = "janet";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sNRhcGG8JysmPHHXeRkYCt7qA75U6flptUEWWun+rDs=";
+    hash = "sha256-MwpfMFdRayhjRJgXqUo2suZjfsw56W8A32qI5r+gz2A=";
   };
 
   postPatch = ''
