From: "Alexander the OK" <34601766+shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtrack: 2026.2.17765 -> 2026.2.19656
Date: Tue, 17 Nov 2026 00:23:11 +0000
Message-ID: <589254.patch.d118469d9b77@nixpkgs.nixlore.dev>
In-Reply-To: <589254@nixpkgs.nixlore.dev>
References: <589254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589254/commits/d118469d9b7776eb136808033aaeb2287c873479
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates YouTrack to the latest stable release. This includes the fixes for
the CVEs tracked in #569361, #568911 and #561157.

(cherry picked from commit 81e8d7d0a648a02b797e341dd9053a24ef09c429)

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 pkgs/by-name/yo/youtrack/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yo/youtrack/package.nix b/pkgs/by-name/yo/youtrack/package.nix
index 25358f378b1f..55563ab22cf9 100644
--- a/pkgs/by-name/yo/youtrack/package.nix
+++ b/pkgs/by-name/yo/youtrack/package.nix
@@ -10,15 +10,15 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "youtrack";
-  version = "2026.2.17765";
+  version = "2026.2.19656";
 
   src = dockerTools.exportImage {
     diskSize = 8192;
     fromImage = dockerTools.pullImage {
       imageName = "jetbrains/youtrack";
       arch = "amd64";
-      imageDigest = "sha256:54d25c6f100330cc43cc60219846711eed5e598bad11ce3611c42756b5ba197a";
-      hash = "sha256-009ZLutj1fv8gPlRuDB+vI3sosIRBg6r87o69aW0v5s=";
+      imageDigest = "sha256:0cf928db7fc51b096a9757a369b0cd0b01b90920bed833cd67cab1865eac9b2f";
+      hash = "sha256-28vQVUiDpL5SOapXz3ajhAEzcK9RP7m0JUUKXZ7X31c=";
     };
   };
   unpackPhase = ''
