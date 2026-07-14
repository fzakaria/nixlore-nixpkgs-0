From: "kenis" <1836362346@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add kenis1108
Date: Tue, 14 Jul 2026 07:42:52 +0000
Message-ID: <541721.patch.444b773f1c42@nixpkgs.nixlore.dev>
In-Reply-To: <541721@nixpkgs.nixlore.dev>
References: <541721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541721/commits/444b773f1c427d7f848a0ce2c3abe74185a1a0a0
X-GitHub-Login: kenis1108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 6 ++++++
 pkgs/by-name/cc/cc-switch/package.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7667360d7624..5344e8f67682 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14384,6 +14384,12 @@
     github = "keller00";
     githubId = 8452750;
   };
+  kenis1108 = {
+    email = "1836362346@qq.com";
+    github = "kenis1108";
+    githubId = 45393183;
+    name = "kenis";
+  };
   kenran = {
     email = "johannes.maier@mailbox.org";
     github = "kenranunderscore";
diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
index 8ca28d54106f..610ac757c695 100644
--- a/pkgs/by-name/cc/cc-switch/package.nix
+++ b/pkgs/by-name/cc/cc-switch/package.nix
@@ -124,7 +124,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/farion1231/cc-switch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     mainProgram = "cc-switch";
-    maintainers = with lib.maintainers; [ imcvampire ];
+    maintainers = with lib.maintainers; [
+      imcvampire
+      kenis1108
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
