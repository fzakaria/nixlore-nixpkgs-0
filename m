From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.matter-python-client: 0.4.3 -> 0.6.5
Date: Mon, 23 Mar 2026 07:42:02 +0000
Message-ID: <502460.patch.466f05825b1a@nixpkgs.nixlore.dev>
In-Reply-To: <502460@nixpkgs.nixlore.dev>
References: <502460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502460/commits/466f05825b1ad41e8dd1dc373b10746e62bb895c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matter-python-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/matter-python-client/default.nix b/pkgs/development/python-modules/matter-python-client/default.nix
index 40993c2a7499..2b52656d7ffa 100644
--- a/pkgs/development/python-modules/matter-python-client/default.nix
+++ b/pkgs/development/python-modules/matter-python-client/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "matter-python-client";
-  version = "0.4.3";
+  version = "0.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SnOo6AQzkIqlZPTDe/dhA1EJ8oTBg37zfjiqheGYxIM=";
+    hash = "sha256-w1RFCb6RTpyVjTMO5OaMrsHX1bbueaPFNhT12FVp5Ok=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python_client";
