From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openai-agents: 0.26.0 -> 0.26.1
Date: Tue, 01 Dec 2026 06:07:25 +0000
Message-ID: <595958.patch.4c14c4c6b3e0@nixpkgs.nixlore.dev>
In-Reply-To: <595958@nixpkgs.nixlore.dev>
References: <595958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595958/commits/4c14c4c6b3e0b2fa59dbdf14557da87d7619a088
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai-agents/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai-agents/default.nix b/pkgs/development/python-modules/openai-agents/default.nix
index 3a695352d270..99ad9989bda4 100644
--- a/pkgs/development/python-modules/openai-agents/default.nix
+++ b/pkgs/development/python-modules/openai-agents/default.nix
@@ -42,13 +42,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openai-agents";
-  version = "0.26.0";
+  version = "0.26.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "openai_agents";
-    hash = "sha256-fyM3aDACJmACpIfc2QmBIGcqRxycnS0hhCFrDKiQcK4=";
+    hash = "sha256-Krt/nq0A88oD2tFskTZbplMlKnLvrJjNC639rNLJSjU=";
   };
 
   pythonRelaxDeps = [
