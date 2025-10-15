From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] python3Packages.langchain-perplexity: relax openai and perplexity deps
Date: Wed, 15 Oct 2025 18:28:47 +0000
Message-ID: <452333.patch.d5258968fc40@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/d5258968fc40ce364a76926f0b217694697c6919
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-perplexity/default.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-perplexity/default.nix b/pkgs/development/python-modules/langchain-perplexity/default.nix
index f9454b5ce0a8..f8b560095730 100644
--- a/pkgs/development/python-modules/langchain-perplexity/default.nix
+++ b/pkgs/development/python-modules/langchain-perplexity/default.nix
@@ -46,6 +46,9 @@ buildPythonPackage rec {
     # Each component release requests the exact latest core.
     # That prevents us from updating individual components.
     "langchain-core"
+    # TODO: remove next two after 1.0.0 release
+    "openai"
+    "perplexity"
   ];
 
   nativeCheckInputs = [
