From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/22] python3Packages.llm-gemini: 0.35 -> 0.36
Date: Wed, 11 Nov 2026 00:14:09 +0000
Message-ID: <586490.patch.98636847aff8@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/98636847aff8e9c25976772b191cb591b4907bc7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-gemini/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-gemini/default.nix b/pkgs/development/python-modules/llm-gemini/default.nix
index 95d18196f82f..d346c516579b 100644
--- a/pkgs/development/python-modules/llm-gemini/default.nix
+++ b/pkgs/development/python-modules/llm-gemini/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "llm-gemini";
-  version = "0.35";
+  version = "0.36";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-gemini";
     tag = version;
-    hash = "sha256-Yi5Z6qyiDTGmCLa+H0R+u2mcUW+PbmFW9vxOhUEJqTY=";
+    hash = "sha256-iO2zjHIzdcWQt6JAY5FCNT8/+9Xb8x2AG7oIybfoQLk=";
   };
 
   build-system = [ setuptools ];
