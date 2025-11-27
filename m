From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-templates-fabric: 0.2 -> 0.2.1
Date: Thu, 27 Nov 2025 17:35:03 +0000
Message-ID: <465686.patch.9e3e749ab653@nixpkgs.nixlore.dev>
In-Reply-To: <465686@nixpkgs.nixlore.dev>
References: <465686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465686/commits/9e3e749ab653654778bac7efa47e4cdf2e5407d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-templates-fabric/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-templates-fabric/default.nix b/pkgs/development/python-modules/llm-templates-fabric/default.nix
index c966d21915ea..1dee56772adf 100644
--- a/pkgs/development/python-modules/llm-templates-fabric/default.nix
+++ b/pkgs/development/python-modules/llm-templates-fabric/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "llm-templates-fabric";
-  version = "0.2";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "simonw";
     repo = "llm-templates-fabric";
     tag = version;
-    hash = "sha256-tfkSjeT9WstUsNCtVr3fMzqELFCtfYphqf3xFGvHaV0=";
+    hash = "sha256-zF7YTJavLM+AFxZ2TZWwWGNwLGgQzUXx4WoO6MnTRZE=";
   };
 
   build-system = [ setuptools ];
