From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-gemini: 0.32 -> 0.35
Date: Tue, 10 Nov 2026 14:54:30 +0000
Message-ID: <586163.patch.8de6cb9872a7@nixpkgs.nixlore.dev>
In-Reply-To: <586163@nixpkgs.nixlore.dev>
References: <586163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586163/commits/8de6cb9872a7791f5f5a70648a03699fa57979c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-gemini/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-gemini/default.nix b/pkgs/development/python-modules/llm-gemini/default.nix
index 2bacb0d7460b..95d18196f82f 100644
--- a/pkgs/development/python-modules/llm-gemini/default.nix
+++ b/pkgs/development/python-modules/llm-gemini/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "llm-gemini";
-  version = "0.32";
+  version = "0.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-gemini";
     tag = version;
-    hash = "sha256-h8aZvkZNDj7Vcc1HZ7mHVYk99Upoeazp0ET6yeRiySo=";
+    hash = "sha256-Yi5Z6qyiDTGmCLa+H0R+u2mcUW+PbmFW9vxOhUEJqTY=";
   };
 
   build-system = [ setuptools ];
