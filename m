From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarnInstallHook: add meta.description
Date: Mon, 24 Nov 2025 17:15:28 +0000
Message-ID: <464630.patch.86fb272649d4@nixpkgs.nixlore.dev>
In-Reply-To: <464630@nixpkgs.nixlore.dev>
References: <464630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464630/commits/86fb272649d44c10a34802878349c05f1876dcc2
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes search.nixos.org give the correct location for the package and
also helps users better understand it
---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 16cdee665d0d..67ee1bb1ef09 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -195,5 +195,8 @@ in
     substitutions = {
       jq = lib.getExe jq;
     };
+    meta = {
+      description = "Prune yarn dependencies and install files for packages using Yarn 1";
+    };
   } ./yarn-install-hook.sh;
 }
