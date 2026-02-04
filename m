From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.mcpadapt: add langchain-anthropic to optinal-dependencies
Date: Wed, 04 Feb 2026 08:21:00 +0000
Message-ID: <486854.patch.c70da41be3a1@nixpkgs.nixlore.dev>
In-Reply-To: <486854@nixpkgs.nixlore.dev>
References: <486854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486854/commits/c70da41be3a10fcfaacc214e0083e9a754064cba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcpadapt/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mcpadapt/default.nix b/pkgs/development/python-modules/mcpadapt/default.nix
index d392480d2b39..c6c5bfb8caed 100644
--- a/pkgs/development/python-modules/mcpadapt/default.nix
+++ b/pkgs/development/python-modules/mcpadapt/default.nix
@@ -6,6 +6,7 @@
   hatchling,
   jsonref,
   langchain,
+  langchain-anthropic,
   langgraph,
   llama-index,
   mcp,
@@ -45,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     crewai = [ crewai ];
     langchain = [
       langchain
-      # langchain-anthropic
+      langchain-anthropic
       langgraph
     ];
     llamaindex = [ llama-index ];
