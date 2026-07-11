From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] python3Packages.langchain-groq: disable alpha, beta, dev, and rc versions for updates
Date: Sat, 11 Jul 2026 18:41:27 +0000
Message-ID: <540822.patch.28ac3e1f9835@nixpkgs.nixlore.dev>
In-Reply-To: <540822@nixpkgs.nixlore.dev>
References: <540822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540822/commits/28ac3e1f9835b2029d6bae74bcdbb399a8be64c7
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-groq/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/langchain-groq/default.nix b/pkgs/development/python-modules/langchain-groq/default.nix
index fc37e5488931..96931c62cfa3 100644
--- a/pkgs/development/python-modules/langchain-groq/default.nix
+++ b/pkgs/development/python-modules/langchain-groq/default.nix
@@ -68,6 +68,7 @@ buildPythonPackage (finalAttrs: {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-groq==";
+      ignoredVersions = "a|b|dev|rc";
     };
   };
 
