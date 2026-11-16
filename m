From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] utf8cpp: 4.2.1 -> 5.0.0
Date: Mon, 16 Nov 2026 08:24:25 +0000
Message-ID: <588926.patch.b0445036ff4f@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/b0445036ff4ffbff039a79edaedffbefa902aeac
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utf8cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index d0861d2a93bf..fff0fc87cde4 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "utf8cpp";
-  version = "4.2.1";
+  version = "5.0.0";
 
   src = fetchFromGitHub {
     owner = "nemtrif";
     repo = "utfcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/YpP2ZThfOL1O7aunjKYv5TCjVzMnXVGEefmBpRBIGY=";
+    hash = "sha256-vTO09rOJTL17glx+yhhnJwe5JGwV73SZtZdV+HQYNVQ=";
   };
 
   nativeBuildInputs = [ cmake ];
