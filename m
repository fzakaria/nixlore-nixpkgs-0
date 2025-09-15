From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crewai: 0.175.0 -> 0.186.1
Date: Mon, 15 Sep 2025 10:49:10 +0000
Message-ID: <443120.patch.ca9c50c34c89@nixpkgs.nixlore.dev>
In-Reply-To: <443120@nixpkgs.nixlore.dev>
References: <443120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443120/commits/ca9c50c34c89756bcf3fb47f6671fb4bf0039b48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crewai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
index 2ea81b677222..f9f8f3c328e4 100644
--- a/pkgs/development/python-modules/crewai/default.nix
+++ b/pkgs/development/python-modules/crewai/default.nix
@@ -44,14 +44,14 @@
 
 buildPythonPackage rec {
   pname = "crewai";
-  version = "0.175.0";
+  version = "0.186.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "crewAIInc";
     repo = "crewAI";
     tag = version;
-    hash = "sha256-F1hw8MTQDA6eW9Rw+MdV3hJHiTuj1SHwu2c39KirPnI=";
+    hash = "sha256-rSVIbRATMq0cfMdgR/+/tNjij0Sk/ErWipy0m8hKvr4=";
   };
 
   build-system = [ hatchling ];
