From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: 0.56.0 -> 0.56.1
Date: Mon, 27 Jul 2026 19:02:55 +0000
Message-ID: <546389.patch.e3b32431a131@nixpkgs.nixlore.dev>
In-Reply-To: <546389@nixpkgs.nixlore.dev>
References: <546389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546389/commits/e3b32431a13188840214d1e8960ca71dc41a3996
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/info.json   | 10 +++++-----
 pkgs/by-name/hy/hyprland/package.nix |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland/info.json b/pkgs/by-name/hy/hyprland/info.json
index ca344a406950..0f8adcf1bafa 100644
--- a/pkgs/by-name/hy/hyprland/info.json
+++ b/pkgs/by-name/hy/hyprland/info.json
@@ -1,7 +1,7 @@
 {
-  "branch": "main",
-  "commit_hash": "36b2e0cfe0c6094dbc47bd42a437431315bb3087",
-  "commit_message": "version: bump to 0.56.0",
-  "date": "2026-07-20",
-  "tag": "v0.56.0"
+  "branch": "v0.56.1-b",
+  "commit_hash": "5c9377c15f85c50648f35ca5a213754f95b93ca0",
+  "commit_message": "version: bump to 0.56.1",
+  "date": "2026-07-27",
+  "tag": "v0.56.1"
 }
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index dc16a98cc29c..8368cf477579 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -85,14 +85,14 @@ let
 in
 customStdenv.mkDerivation (finalAttrs: {
   pname = "hyprland" + optionalString debug "-debug";
-  version = "0.56.0";
+  version = "0.56.1";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland";
     fetchSubmodules = true;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TWj51lMAgmEYl5x87wsKbuyWDk6QEG5t1uchw9zdJNE=";
+    hash = "sha256-u3DU6wmJ2PZk8kAOnx64MTlVxp/hZH+oUtXouj1E3+0=";
   };
 
   postPatch = ''
