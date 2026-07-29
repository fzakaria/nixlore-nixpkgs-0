From: =?utf-8?q?J=C3=A9r=C3=A9my_Audiger?= <jeremy.audiger@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.agent-client-protocol: 0.10.1 -> 0.11.1
Date: Wed, 29 Jul 2026 14:42:47 +0000
Message-ID: <547110.patch.906efb89129b@nixpkgs.nixlore.dev>
In-Reply-To: <547110@nixpkgs.nixlore.dev>
References: <547110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547110/commits/906efb89129b6ceb92ca96eb051559cda645f051
X-GitHub-Login: jaudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jérémy Audiger <jeremy.audiger@icloud.com>
---
 .../python-modules/agent-client-protocol/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/agent-client-protocol/default.nix b/pkgs/development/python-modules/agent-client-protocol/default.nix
index a4c117d13d6a..a1cdec94b3c3 100644
--- a/pkgs/development/python-modules/agent-client-protocol/default.nix
+++ b/pkgs/development/python-modules/agent-client-protocol/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "agent-client-protocol";
-  version = "0.10.1";
+  version = "0.11.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "agentclientprotocol";
     repo = "python-sdk";
     tag = finalAttrs.version;
-    hash = "sha256-iVmNzAx/YlvFXXVPjS1SmjDqGAr9aRDdSW93Nw2ayAY=";
+    hash = "sha256-R4DYTUuy7vs4c+8k4nF7IjOWVjICGe/Zf9/QlyXu94U=";
   };
 
   build-system = [
