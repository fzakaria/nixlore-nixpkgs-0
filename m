From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ssocr: 2.25.1 -> 2.26.0
Date: Mon, 02 Nov 2026 00:37:54 +0000
Message-ID: <582029.patch.b2622c04031c@nixpkgs.nixlore.dev>
In-Reply-To: <582029@nixpkgs.nixlore.dev>
References: <582029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582029/commits/b2622c04031c431b04b005655b323b46f91f4b43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssocr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/ssocr/package.nix b/pkgs/by-name/ss/ssocr/package.nix
index 9c7a823d0831..67adb1321a0b 100644
--- a/pkgs/by-name/ss/ssocr/package.nix
+++ b/pkgs/by-name/ss/ssocr/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ssocr";
-  version = "2.25.1";
+  version = "2.26.0";
 
   src = fetchFromGitHub {
     owner = "auerswal";
     repo = "ssocr";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GRjUCE4l/IIAqV+W2s/+HaGMKqfSTmEQeW28o4Gkw/A=";
+    hash = "sha256-BRsDnJ0nXgx6GR74uRQONySp0Xdhnn7f+6E5nUwxDLQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];
