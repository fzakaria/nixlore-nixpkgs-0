From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] python3Packages.langchain-text-splitters: disable alpha, beta, dev, and rc versions for updates
Date: Sat, 11 Jul 2026 18:41:35 +0000
Message-ID: <540822.patch.71175c8bf40b@nixpkgs.nixlore.dev>
In-Reply-To: <540822@nixpkgs.nixlore.dev>
References: <540822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540822/commits/71175c8bf40bf77b9e1845fc86f1344d857c0d86
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-text-splitters/default.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/langchain-text-splitters/default.nix b/pkgs/development/python-modules/langchain-text-splitters/default.nix
index 90b04c0ef3ff..f6541ba9bd38 100644
--- a/pkgs/development/python-modules/langchain-text-splitters/default.nix
+++ b/pkgs/development/python-modules/langchain-text-splitters/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage (finalAttrs: {
     skipBulkUpdate = true;
     updateScript = gitUpdater {
       rev-prefix = "langchain-text-splitters==";
+      ignoredVersions = "a|b|dev|rc";
     };
   };
 
