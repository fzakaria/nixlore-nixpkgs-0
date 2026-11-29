From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.elevenlabs: 2.79.0 -> 2.80.0
Date: Sun, 29 Nov 2026 04:37:00 +0000
Message-ID: <594885.patch.4bc9a7f6666d@nixpkgs.nixlore.dev>
In-Reply-To: <594885@nixpkgs.nixlore.dev>
References: <594885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594885/commits/4bc9a7f6666d6f4a872282eeb17c1241e14d7ae9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elevenlabs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index 01ea848ec5f7..77625c2831b2 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "elevenlabs";
-  version = "2.79.0";
+  version = "2.80.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elevenlabs";
     repo = "elevenlabs-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6P4rVou+aIGQR52HOBJpb4PnJ1wGKrmmfyF2OxmWsQs=";
+    hash = "sha256-wot9gR9Ag+t2S0m74A1RPbA7voO8I/CiNsAJ4+fcX9I=";
   };
 
   build-system = [ poetry-core ];
