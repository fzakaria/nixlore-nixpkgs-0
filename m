From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] python3Packages.langchain-ollama: remove explicit strictDeps
Date: Fri, 18 Sep 2026 14:02:56 +0000
Message-ID: <564599.patch.416a5ea2a5e0@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/416a5ea2a5e0f633e81817d1f3af97b7c4a9e6ba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-ollama/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-ollama/default.nix b/pkgs/development/python-modules/langchain-ollama/default.nix
index cbe175a371ac..93a4e135ce39 100644
--- a/pkgs/development/python-modules/langchain-ollama/default.nix
+++ b/pkgs/development/python-modules/langchain-ollama/default.nix
@@ -26,7 +26,6 @@ buildPythonPackage (finalAttrs: {
   version = "1.1.0";
   pyproject = true;
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
