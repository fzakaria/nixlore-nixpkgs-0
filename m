From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fireworks-ai: 1.2.33 -> 1.2.36
Date: Sat, 21 Nov 2026 15:16:34 +0000
Message-ID: <591356.patch.90e9c01fffc8@nixpkgs.nixlore.dev>
In-Reply-To: <591356@nixpkgs.nixlore.dev>
References: <591356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591356/commits/90e9c01fffc80f791ef9cd9269081fa1c5a62db7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fireworks-ai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
index b8ba2bc41751..002e33e63d6c 100644
--- a/pkgs/development/python-modules/fireworks-ai/default.nix
+++ b/pkgs/development/python-modules/fireworks-ai/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fireworks-ai";
-  version = "1.2.33";
+  version = "1.2.36";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fw-ai-external";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UwJTdXZdo4YV4sAYR1pIgqDGAaD1wfIAVY2JWlvx26E=";
+    hash = "sha256-VzrPCFZHTuNvyigok1LyJWMOQ0W5HIO9BrUEytDfZ18=";
   };
 
   postPatch = ''
