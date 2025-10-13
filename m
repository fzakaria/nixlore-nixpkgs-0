From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vicinae: add dawnofmidnight as maintainer
Date: Mon, 13 Oct 2025 13:45:26 +0000
Message-ID: <451675.patch.c3de6560800c@nixpkgs.nixlore.dev>
In-Reply-To: <451675@nixpkgs.nixlore.dev>
References: <451675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451675/commits/c3de6560800c6b17cb1dcce740f837076b58295f
X-GitHub-Login: zstg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/451675#discussion_r2463921396
---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/vi/vicinae/package.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 13fe420f2c3b..6fb7d5c01638 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5970,6 +5970,12 @@
     githubId = 49904992;
     name = "Dawid Sowa";
   };
+  dawnofmidnight = {
+    email = "dawnofmidnight@duck.com";
+    github = "dawnofmidnight";
+    githubId = 78233879;
+    name = "whispers";
+  };
   dawoox = {
     email = "contact@antoinebellanger.fr";
     github = "Dawoox";
diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 0574940e3908..4d1821001131 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -94,7 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "A focused launcher for your desktop — native, fast, extensible";
     homepage = "https://github.com/vicinaehq/vicinae";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ zstg ];
+    maintainers = with lib.maintainers; [
+      dawnofmidnight
+      zstg
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "vicinae";
   };
