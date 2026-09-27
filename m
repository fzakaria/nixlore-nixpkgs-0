From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.pydantic-graph: 2.31.1 -> 2.54.0
Date: Sun, 27 Sep 2026 22:39:43 +0000
Message-ID: <567683.patch.2d8d75163a94@nixpkgs.nixlore.dev>
In-Reply-To: <567683@nixpkgs.nixlore.dev>
References: <567683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567683/commits/2d8d75163a947dc15987bd2cc9f27c801d7dc026
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-graph/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pydantic-graph/default.nix b/pkgs/development/python-modules/pydantic-graph/default.nix
index 1eb696ddea0a..76f036f8a3e4 100644
--- a/pkgs/development/python-modules/pydantic-graph/default.nix
+++ b/pkgs/development/python-modules/pydantic-graph/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage (finalAttrs: {
   version = "2.54.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic-ai";
