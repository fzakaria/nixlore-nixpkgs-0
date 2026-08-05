From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srt-xtransmit: 0.2.0 -> 0.3.0
Date: Wed, 05 Aug 2026 19:19:34 +0000
Message-ID: <549638.patch.bd954bb164b4@nixpkgs.nixlore.dev>
In-Reply-To: <549638@nixpkgs.nixlore.dev>
References: <549638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549638/commits/bd954bb164b4d68de5df12621db45efb46580c8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srt-xtransmit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/srt-xtransmit/package.nix b/pkgs/by-name/sr/srt-xtransmit/package.nix
index 379cc05573a9..1c134e5e0549 100644
--- a/pkgs/by-name/sr/srt-xtransmit/package.nix
+++ b/pkgs/by-name/sr/srt-xtransmit/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation rec {
   pname = "srt-xtransmit";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "maxsharabayko";
     repo = "srt-xtransmit";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-AEqVJr7TLH+MV4SntZhFFXTttnmcywda/P1EoD2px6E=";
+    hash = "sha256-v2JMkuSChO6SWh33qG1Js6JSOXAQls0FKFkg314ULUU=";
   };
 
   nativeBuildInputs = [
