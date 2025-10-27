From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-perplexity: 2025.6.0 -> 2025.10.0
Date: Mon, 27 Oct 2025 16:34:19 +0000
Message-ID: <456238.patch.124fecf2823c@nixpkgs.nixlore.dev>
In-Reply-To: <456238@nixpkgs.nixlore.dev>
References: <456238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456238/commits/124fecf2823c5658d635dc178fe490cc21bfb43e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-perplexity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-perplexity/default.nix b/pkgs/development/python-modules/llm-perplexity/default.nix
index 6c9f24df3236..6e2cb794220b 100644
--- a/pkgs/development/python-modules/llm-perplexity/default.nix
+++ b/pkgs/development/python-modules/llm-perplexity/default.nix
@@ -19,14 +19,14 @@
 }:
 buildPythonPackage rec {
   pname = "llm-perplexity";
-  version = "2025.6.0";
+  version = "2025.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hex";
     repo = "llm-perplexity";
     tag = version;
-    hash = "sha256-LTf2TY5bjSb7ARXrhWj1ctGuMpnq2Kl/kv/hrgX/m/M=";
+    hash = "sha256-8vgHlua+fPwZf2Accf0/CMFBIFAEZujP4hB3yTbLGG8=";
   };
 
   build-system = [ setuptools ];
