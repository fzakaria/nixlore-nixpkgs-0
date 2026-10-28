From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.database-mongodb: 0.0.1 -> 0.0.2
Date: Wed, 28 Oct 2026 22:43:20 +0000
Message-ID: <580268.patch.277619a760da@nixpkgs.nixlore.dev>
In-Reply-To: <580268@nixpkgs.nixlore.dev>
References: <580268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580268/commits/277619a760da3b8a18fed7c33aa7d64e81be5720
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/openbao/plugins/database-mongodb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/database-mongodb/package.nix b/pkgs/by-name/op/openbao/plugins/database-mongodb/package.nix
index 7f8c8abb3c12..a2d51c98fcd2 100644
--- a/pkgs/by-name/op/openbao/plugins/database-mongodb/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/database-mongodb/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "database-mongodb";
   pluginType = "database";
   pluginName = "mongodb-database-plugin";
-  version = "0.0.1";
+  version = "0.0.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "database-mongodb-v${finalAttrs.version}";
-    hash = "sha256-vsYNbdw5NI5upYjEomFwPyVyk8GkPY6aTxdjL3/AGD4=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-VzYdX3uV884+q+QpS6O3GIh8DhplF787RE2+2KWsOCs=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao database plugin to generate MongoDB database credentials";
