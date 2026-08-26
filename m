From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srt: 1.5.6 -> 1.5.7
Date: Wed, 26 Aug 2026 15:28:08 +0000
Message-ID: <556761.patch.1f5f4ac8710c@nixpkgs.nixlore.dev>
In-Reply-To: <556761@nixpkgs.nixlore.dev>
References: <556761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556761/commits/1f5f4ac8710c4475dd10ae87d7bda9c37c477d6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Niklas Hambüchen <mail@nh2.me>
---
 pkgs/by-name/sr/srt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/srt/package.nix b/pkgs/by-name/sr/srt/package.nix
index 7021a2f3b6ab..7330ee82bd43 100644
--- a/pkgs/by-name/sr/srt/package.nix
+++ b/pkgs/by-name/sr/srt/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "srt";
-  version = "1.5.6";
+  version = "1.5.7";
 
   src = fetchFromGitHub {
     owner = "Haivision";
     repo = "srt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fdgj6URuMaem+ZVy7D8Hnf2Ev1HindevdvX0xyxCL4M=";
+    hash = "sha256-PMSwAfAafOd3UAfpVb6HD9VJgRtErUxElNPu7rkBC50=";
   };
 
   nativeBuildInputs = [ cmake ];
