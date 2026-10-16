From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtmidi: 6.0.0 -> 6.1.0
Date: Fri, 16 Oct 2026 07:02:42 +0000
Message-ID: <574733.patch.2833ccd4a631@nixpkgs.nixlore.dev>
In-Reply-To: <574733@nixpkgs.nixlore.dev>
References: <574733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574733/commits/2833ccd4a631842b5c4a8e369855241d3e9c4793
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtmidi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtmidi/package.nix b/pkgs/by-name/rt/rtmidi/package.nix
index 774c754447d3..a39316987770 100644
--- a/pkgs/by-name/rt/rtmidi/package.nix
+++ b/pkgs/by-name/rt/rtmidi/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rtmidi";
-  version = "6.0.0";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "thestk";
     repo = "rtmidi";
     tag = version;
-    hash = "sha256-QuUeFx8rPpe0+exB3chT6dUceDa/7ygVy+cQYykq7e0=";
+    hash = "sha256-XUoRaQWROVBOdd4B5Mt0h7Dqm1dRCUCqML/NAGrxfqQ=";
   };
 
   nativeBuildInputs = [
