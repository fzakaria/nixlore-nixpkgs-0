From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tplink-omada-client: 1.5.13 -> 1.5.14
Date: Sun, 01 Nov 2026 13:54:32 +0000
Message-ID: <581767.patch.45c3e0dd34e2@nixpkgs.nixlore.dev>
In-Reply-To: <581767@nixpkgs.nixlore.dev>
References: <581767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581767/commits/45c3e0dd34e2d512617f6eb19ff96724e84a8e82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tplink-omada-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tplink-omada-client/default.nix b/pkgs/development/python-modules/tplink-omada-client/default.nix
index 13926644f020..cb6dda01065a 100644
--- a/pkgs/development/python-modules/tplink-omada-client/default.nix
+++ b/pkgs/development/python-modules/tplink-omada-client/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tplink-omada-client";
-  version = "1.5.13";
+  version = "1.5.14";
   pyproject = true;
 
   src = fetchPypi {
     pname = "tplink_omada_client";
     inherit (finalAttrs) version;
-    hash = "sha256-hnqWRs4O4bDTHneULGk31RLSRs6UzvyIgoHbsmkWPhQ=";
+    hash = "sha256-VFQssY0Ax+GZFEoP6nSvDUk0dissJd2bpwLvBJU0v7E=";
   };
 
   build-system = [ hatchling ];
