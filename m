From: "samoht9277" <totobighouse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Added two more maintainers.
Date: Wed, 15 Oct 2025 17:40:52 +0000
Message-ID: <452323.patch.6b2489faa3f7@nixpkgs.nixlore.dev>
In-Reply-To: <452323@nixpkgs.nixlore.dev>
References: <452323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452323/commits/6b2489faa3f74b0f1bea90e21dae3187280c3842
X-GitHub-Login: samoht9277
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 10 ++++++++++
 pkgs/by-name/et/ethrex-bin/package.nix |  2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9e030dcbc19..62552fb3538f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12915,6 +12915,11 @@
     githubId = 589502;
     name = "James Szalay";
   };
+  juanbono = {
+    name = "Juan Bono";
+    github = "juanbono";
+    githubId = 2772065;
+  };
   juancmuller = {
     email = "nix@juancmuller.com";
     githubId = 208500;
@@ -14586,6 +14591,11 @@
     githubId = 6652840;
     matrix = "@jade_:matrix.org";
   };
+  lferrigno = {
+    name = "Leando Ferrigno";
+    github = "lferrigno";
+    githubId = 5018415;
+  };
   lgbishop = {
     email = "lachlan.bishop@hotmail.com";
     github = "lgbishop";
diff --git a/pkgs/by-name/et/ethrex-bin/package.nix b/pkgs/by-name/et/ethrex-bin/package.nix
index 374d7390e58d..e6f36d671fa4 100644
--- a/pkgs/by-name/et/ethrex-bin/package.nix
+++ b/pkgs/by-name/et/ethrex-bin/package.nix
@@ -57,6 +57,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = builtins.attrNames urls;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     changelog = "https://github.com/lambdaclass/ethrex/releases/tag/v${version}";
-    maintainers = with maintainers; [ samoht9277 klaus993 ];
+    maintainers = with maintainers; [ samoht9277 klaus993 juanbono lferrigno ];
   };
 })
