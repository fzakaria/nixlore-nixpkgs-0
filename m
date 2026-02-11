From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microcode-intel: 20251111 -> 20260210
Date: Wed, 11 Feb 2026 03:31:17 +0000
Message-ID: <489301.patch.879d3e1cb0fd@nixpkgs.nixlore.dev>
In-Reply-To: <489301@nixpkgs.nixlore.dev>
References: <489301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489301/commits/879d3e1cb0fdd7d78c18cc9fd596542febc86e32
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Intel microcode and, while on it, switch from attribute rev to
tag.

https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/blob/main/releasenote.md

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit dde325fb23c6549d0b02979bc991fca84c85eca0)
---
 pkgs/by-name/mi/microcode-intel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/microcode-intel/package.nix b/pkgs/by-name/mi/microcode-intel/package.nix
index 0f3b11e9a8c4..a77973162b44 100644
--- a/pkgs/by-name/mi/microcode-intel/package.nix
+++ b/pkgs/by-name/mi/microcode-intel/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microcode-intel";
-  version = "20251111";
+  version = "20260210";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "Intel-Linux-Processor-Microcode-Data-Files";
-    rev = "microcode-${finalAttrs.version}";
-    hash = "sha256-Gn3VKagfMtYbtkh70TlDmy0OBUUbsRiRxHkJtTGEVrY=";
+    tag = "microcode-${finalAttrs.version}";
+    hash = "sha256-c5DAcaXO8FuZtbzrNwjS5E8JEKHb4rFo0CVm1xfDtcY=";
   };
 
   nativeBuildInputs = [ libarchive ];
