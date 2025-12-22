From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-perplexity: 2025.10.0 -> 2025.12.0
Date: Mon, 22 Dec 2025 23:23:53 +0000
Message-ID: <473441.patch.f2911fe1a9e4@nixpkgs.nixlore.dev>
In-Reply-To: <473441@nixpkgs.nixlore.dev>
References: <473441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473441/commits/f2911fe1a9e4e1e523743f9fab3f232fff3d10a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-perplexity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-perplexity/default.nix b/pkgs/development/python-modules/llm-perplexity/default.nix
index 6e2cb794220b..1fd3067f50b2 100644
--- a/pkgs/development/python-modules/llm-perplexity/default.nix
+++ b/pkgs/development/python-modules/llm-perplexity/default.nix
@@ -19,14 +19,14 @@
 }:
 buildPythonPackage rec {
   pname = "llm-perplexity";
-  version = "2025.10.0";
+  version = "2025.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hex";
     repo = "llm-perplexity";
     tag = version;
-    hash = "sha256-8vgHlua+fPwZf2Accf0/CMFBIFAEZujP4hB3yTbLGG8=";
+    hash = "sha256-jPSYwhEGph/1C9n/fv1nZurY4Inu/XNHYSE1r86N1Kw=";
   };
 
   build-system = [ setuptools ];
