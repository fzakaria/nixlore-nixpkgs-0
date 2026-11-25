From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-perplexity: 1.4.2 -> 1.5.0
Date: Wed, 25 Nov 2026 00:38:06 +0000
Message-ID: <592754.patch.929278d0db74@nixpkgs.nixlore.dev>
In-Reply-To: <592754@nixpkgs.nixlore.dev>
References: <592754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592754/commits/929278d0db741d945c7fb0ce8ee00dc8895aae07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-perplexity/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-perplexity/default.nix b/pkgs/development/python-modules/langchain-perplexity/default.nix
index b81480b14e7f..1af764d84ca2 100644
--- a/pkgs/development/python-modules/langchain-perplexity/default.nix
+++ b/pkgs/development/python-modules/langchain-perplexity/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-perplexity";
-  version = "1.4.2";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-perplexity==${finalAttrs.version}";
-    hash = "sha256-rlHBCHiVHqnoMq+oCqsVMZTZ9cP94C62ZV2/335cJXI=";
+    hash = "sha256-eGSzMMmAP9IwiaU7LttyAMgT20tzLYqsXDT3GSpnwmg=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/perplexity";
