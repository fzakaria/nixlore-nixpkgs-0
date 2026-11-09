From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.57.1 -> 0.57.2
Date: Mon, 09 Nov 2026 12:44:39 +0000
Message-ID: <585430.patch.30e38c0fc660@nixpkgs.nixlore.dev>
In-Reply-To: <585430@nixpkgs.nixlore.dev>
References: <585430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585430/commits/30e38c0fc660e5164be7cfcd6b36442ca3758d7b
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index 37a1ca133bb0..ccffceff74db 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.57.1-b",
-  "commit_hash": "acc1aa0bfd4bd575dcb0f76c35ccf12b660a1ab9",
-  "commit_message": "[gha] Nix: update inputs",
-  "date": "2026-11-03",
-  "tag": "v0.57.1"
+  "branch": "v0.57.2-b",
+  "commit_hash": "11cbc6c577b84ffb1edf4df3fc5b6128c3ae6947",
+  "commit_message": "VERSION: bump to 0.57.2",
+  "date": "2026-11-09",
+  "tag": "v0.57.2"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 3f6f1fa537b9..e03f211152d2 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -91,13 +91,13 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.57.1";
+  version = "0.57.2";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rzgV88xhWkgYfVMj4QkwV8/BmB7iRzVa1cazEcGyXMg=";
+    hash = "sha256-kzhNQmKtX7lH69fQTNYZckZgV35ZK3rs25/2W7FGlbQ=";
   };
 
   postPatch = ''
