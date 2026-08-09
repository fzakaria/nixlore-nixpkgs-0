From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pydantic-ai-slim: 2.21.0 -> 2.27.0
Date: Sun, 09 Aug 2026 20:41:52 +0000
Message-ID: <550894.patch.97f68d9a4e9d@nixpkgs.nixlore.dev>
In-Reply-To: <550894@nixpkgs.nixlore.dev>
References: <550894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550894/commits/97f68d9a4e9daec2c737a78dd9c6644ede87f74c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-ai-slim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
index 0241e2cba6ba..152a5a470f24 100644
--- a/pkgs/development/python-modules/pydantic-ai-slim/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydantic-ai-slim";
-  version = "2.21.0";
+  version = "2.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-ai";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hcCGy0Ke9kYit4vMyIWCz6q+EbIOFQmk0CQIBXWNcGU=";
+    hash = "sha256-9T1y3PARJVPdfVHaAVz1ApPIyCjijxYgvqM/enbgVaU=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/pydantic_ai_slim";
