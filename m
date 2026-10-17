From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/49] python3Packages.openai-agents: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:38 +0000
Message-ID: <575230.patch.c2f0a50ecfc4@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/c2f0a50ecfc4aa4da6b426830b3ef4e4876381a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai-agents/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index 6e07cd9f63ac..1eaf787a4010 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage (finalAttrs: {
   pname = "openai-agents";
   version = "0.22.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
