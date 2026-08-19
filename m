From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perfect_dark: 0-unstable-2026-05-29 -> 0-unstable-2026-08-13
Date: Wed, 19 Aug 2026 15:04:37 +0000
Message-ID: <554337.patch.aba85cf9da7d@nixpkgs.nixlore.dev>
In-Reply-To: <554337@nixpkgs.nixlore.dev>
References: <554337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554337/commits/aba85cf9da7d0019b0fc0851e9d75e11b9f365a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perfect_dark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
index fb2bd0ebac46..f8e06b8a6aa7 100644
--- a/pkgs/by-name/pe/perfect_dark/package.nix
+++ b/pkgs/by-name/pe/perfect_dark/package.nix
@@ -22,13 +22,13 @@ assert lib.assertOneOf "romID" romID roms;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "perfect_dark";
-  version = "0-unstable-2026-05-29";
+  version = "0-unstable-2026-08-13";
 
   src = fetchFromGitHub {
     owner = "perfect-dark-pc-port";
     repo = "perfect_dark";
-    rev = "514bf7affd3259b7919165201342ff81a026d92c";
-    hash = "sha256-HjkVk7AJFTpWE2RqQTwEp6vUzocIjMp7xs8c6Az7CBo=";
+    rev = "32a1cb9f268dd3ac73016801025c6bbbfa20130f";
+    hash = "sha256-tKCIm5GbSQC4b2N61zwluUq3IPZUiIi4q5qktgQji1E=";
 
     postFetch = ''
       pushd $out
