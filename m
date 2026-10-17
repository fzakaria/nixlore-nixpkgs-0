From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/49] python3Packages.vllm-tt-plugin: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:51 +0000
Message-ID: <575230.patch.24a230945754@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/24a2309457546928c62e3594774cb78934c0eef7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm-tt-plugin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/vllm-tt-plugin/default.nix b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
index fb0a2c157388..96f159e11f86 100644
--- a/pkgs/development/python-modules/vllm-tt-plugin/default.nix
+++ b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
@@ -20,7 +20,6 @@ buildPythonPackage (finalAttrs: {
   pname = "vllm-tt-plugin";
   version = "0.1.0-unstable-2026-10-09";
   pyproject = true;
-  __structuredAttrs = true;
 
   disabled = pythonAtLeast "3.14";
 
