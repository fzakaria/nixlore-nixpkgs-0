From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.56.1 -> 0.56.2
Date: Sun, 09 Aug 2026 20:45:58 +0000
Message-ID: <550896.patch.4116e6448451@nixpkgs.nixlore.dev>
In-Reply-To: <550896@nixpkgs.nixlore.dev>
References: <550896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550896/commits/4116e6448451d200c9462e131f7fb64b99e6016f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index 0f8adcf1bafa..17dc90147fc3 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.56.1-b",
-  "commit_hash": "5c9377c15f85c50648f35ca5a213754f95b93ca0",
-  "commit_message": "version: bump to 0.56.1",
-  "date": "2026-07-27",
-  "tag": "v0.56.1"
+  "branch": "v0.56.2-b",
+  "commit_hash": "efb50993780079460b0cbed1363e2166a2de1d9f",
+  "commit_message": "[gha] Nix: update inputs",
+  "date": "2026-08-05",
+  "tag": "v0.56.2"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 912078403c4c..75a3d02bd34d 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -85,14 +85,14 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.56.1";
+  version = "0.56.2";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u3DU6wmJ2PZk8kAOnx64MTlVxp/hZH+oUtXouj1E3+0=";
+    hash = "sha256-jOcfiv+Zs2iz5oTIQcJXZ0+5MfqW0oLgGxD0cKdmXpE=";
   };
 
   postPatch = ''
