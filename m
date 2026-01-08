From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmlgui: 210420-preview-unstable-2024-04-15 -> 210420-preview-unstable-2026-01-09
Date: Thu, 08 Jan 2026 19:01:41 +0000
Message-ID: <478164.patch.c0b8a08543fc@nixpkgs.nixlore.dev>
In-Reply-To: <478164@nixpkgs.nixlore.dev>
References: <478164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478164/commits/c0b8a08543fc651cc01e851ebef0ffd14d2373de
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes compatibility with GCC 15.
---
 pkgs/applications/audio/mmlgui/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/mmlgui/default.nix b/pkgs/applications/audio/mmlgui/default.nix
index 97db1d5a099e..18a8cdf57618 100644
--- a/pkgs/applications/audio/mmlgui/default.nix
+++ b/pkgs/applications/audio/mmlgui/default.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation {
   pname = "mmlgui";
-  version = "210420-preview-unstable-2024-04-15";
+  version = "210420-preview-unstable-2026-01-09";
 
   src = fetchFromGitHub {
     owner = "superctr";
     repo = "mmlgui";
-    rev = "e49f225ac2b2d46056b2c45a5d31c544227c4968";
+    rev = "9803a154c5fdbe6e88956e391ea0d5c4eae18cdc";
     fetchSubmodules = true;
-    hash = "sha256-hj2k1BrE8AA2HTBEO03RammlZV2U4KW0gLJmFNiaSvI=";
+    hash = "sha256-3HMSVSgqusIhFf7jheyC2ytoJqSsJA8yYUnhxvdteq0=";
   };
 
   postPatch = ''
