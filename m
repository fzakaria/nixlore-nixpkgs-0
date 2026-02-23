From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] h3_4: 4.3.0 -> 4.4.1
Date: Mon, 23 Feb 2026 16:51:35 +0000
Message-ID: <493392.patch.35d6a9858364@nixpkgs.nixlore.dev>
In-Reply-To: <493392@nixpkgs.nixlore.dev>
References: <493392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493392/commits/35d6a98583649490827e1f5ac410d8d33e2c52d9
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uber/h3/blob/refs/tags/v4.4.1/CHANGELOG.md
https://github.com/uber/h3/compare/refs/tags/v4.3.0...refs/tags/v4.4.1
---
 pkgs/development/misc/h3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/h3/default.nix b/pkgs/development/misc/h3/default.nix
index ea7dc1db013f..a18ab9a553f7 100644
--- a/pkgs/development/misc/h3/default.nix
+++ b/pkgs/development/misc/h3/default.nix
@@ -56,7 +56,7 @@ in
   };
 
   h3_4 = generic {
-    version = "4.3.0";
-    hash = "sha256-DUILKZ1QvML6qg+WdOxir6zRsgTvk+En6yjeFf6MQBg=";
+    version = "4.4.1";
+    hash = "sha256-tKonXauTJiOb5DV56tOmnvba7eNYcWTnOvCSokheVsY=";
   };
 }
