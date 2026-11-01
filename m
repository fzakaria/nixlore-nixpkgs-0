From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] far2l: 2.9.1-unstable-2026-10-10 -> 2.9.1-unstable-2026-10-27
Date: Sun, 01 Nov 2026 04:34:56 +0000
Message-ID: <581647.patch.cd663950213c@nixpkgs.nixlore.dev>
In-Reply-To: <581647@nixpkgs.nixlore.dev>
References: <581647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581647/commits/cd663950213c90354967455b735d1c76dec68b21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/far2l/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 7b9b5c25bd7b..4de2e77c8961 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -46,13 +46,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "far2l";
-  version = "2.9.1-unstable-2026-10-10";
+  version = "2.9.1-unstable-2026-10-27";
 
   src = fetchFromGitHub {
     owner = "elfmz";
     repo = "far2l";
-    rev = "5ec2011794fa0c781e6dde92c84c77b5ae02b25b";
-    hash = "sha256-nBcZNIRMKWxMaTPVdXF08KpNPCh/VbgmD2Q4e0rGqCw=";
+    rev = "1bd345fe9708f94e03209bd443c2ca2303b39c25";
+    hash = "sha256-0898sWltJcgupef3xvazb6e2z9s/XrS8z1XRtdGsXzM=";
   };
 
   nativeBuildInputs = [
