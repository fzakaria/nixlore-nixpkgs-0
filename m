From: "Anjishnu Banerjee" <kaezr.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add kaezrr
Date: Fri, 25 Sep 2026 10:37:47 +0000
Message-ID: <566801.patch.c7f75f4f4335@nixpkgs.nixlore.dev>
In-Reply-To: <566801@nixpkgs.nixlore.dev>
References: <566801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566801/commits/c7f75f4f4335b574be2dae0db6bc8fe1e3ce8675
X-GitHub-Login: kaezrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 6 ++++++
 pkgs/by-name/qm/qmk-udev-rules/package.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1c3501da8a1d..9264a819469c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14660,6 +14660,12 @@
     github = "kaeeraa";
     githubId = 99148867;
   };
+  kaezrr = {
+     name = "Anjishnu Banerjee";
+     email = "kaezr.dev@gmail.com";
+     github = "kaezrr";
+     githubId = 107052359;
+  };
   kagehisa = {
     name = "Sven Woelfel";
     email = "woelfel.pub@gmail.com";
diff --git a/pkgs/by-name/qm/qmk-udev-rules/package.nix b/pkgs/by-name/qm/qmk-udev-rules/package.nix
index 4a38d91b65ea..74527eaf3597 100644
--- a/pkgs/by-name/qm/qmk-udev-rules/package.nix
+++ b/pkgs/by-name/qm/qmk-udev-rules/package.nix
@@ -40,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Official QMK udev rules list";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ miniharinn ];
+    maintainers = with lib.maintainers; [
+      miniharinn
+      kaezrr
+    ];
   };
 })
