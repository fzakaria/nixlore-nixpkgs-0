From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.53.1 -> 0.53.2
Date: Fri, 23 Jan 2026 16:36:21 +0000
Message-ID: <483111.patch.6c3797396fa8@nixpkgs.nixlore.dev>
In-Reply-To: <483111@nixpkgs.nixlore.dev>
References: <483111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483111/commits/6c3797396fa8e22b48e7ce3f4686ad26f2fe6dd3
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index e64ffcd33f8b..061f732badf9 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "v0.53.1-b",
-  "commit_hash": "ab1d80f3d6aebd57a0971b53a1993b1c1dfe0b09",
-  "commit_message": "version: bump to 0.53.1",
-  "date": "2026-01-02",
-  "tag": "v0.53.1"
+  "branch": "v0.53.2-b",
+  "commit_hash": "39f3feddbee4a66be9608ed1eb7e73878d596b50",
+  "commit_message": "[gha] Nix: update inputs",
+  "date": "2026-01-23",
+  "tag": "v0.53.2"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 4367c0017790..6702a0df4186 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -91,14 +91,14 @@ assert assertMsg (
 
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.53.1";
+  version = "0.53.2";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hzhaKo5Cx/hr0QWXnpbF59TzF1GwVPCdT70Zbcxgyg4=";
+    hash = "sha256-aDecEI6KQ4FIvD4CRST6HTikXe0aYXeopB1HnV1tQJM=";
   };
 
   postPatch = ''
