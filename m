From: "Alex" <68864584+alexbunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add alexbunt
Date: Fri, 04 Sep 2026 15:57:11 +0000
Message-ID: <559945.patch.abaee344fc6e@nixpkgs.nixlore.dev>
In-Reply-To: <559945@nixpkgs.nixlore.dev>
References: <559945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559945/commits/abaee344fc6ec184d1a29a516a2bc59a58cbca38
X-GitHub-Login: UnluckyParsnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                          | 6 ++++++
 pkgs/development/python-modules/kernels-data/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b96c9aecccc..e1d91cf020c1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1370,6 +1370,12 @@
     githubId = 1876617;
     name = "Alex Biehl";
   };
+  alexbunt = {
+    email = "git@alexbunt.com";
+    github = "alexbunt";
+    githubId = 68864584;
+    name = "Alex Bunt";
+  };
   alexchapman = {
     email = "alex@farfromthere.net";
     github = "AJChapman";
diff --git a/pkgs/development/python-modules/kernels-data/default.nix b/pkgs/development/python-modules/kernels-data/default.nix
index c1833573327e..abefc710b376 100644
--- a/pkgs/development/python-modules/kernels-data/default.nix
+++ b/pkgs/development/python-modules/kernels-data/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/huggingface/kernels";
     changelog = "https://github.com/huggingface/kernels/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ osbm ];
+    maintainers = with lib.maintainers; [ alexbunt ];
   };
 })
