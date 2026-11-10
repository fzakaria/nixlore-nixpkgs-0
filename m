From: "tf" <kaersagen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions.argos: 50 -> 50-unstable-2026-10-19
Date: Tue, 10 Nov 2026 00:56:53 +0000
Message-ID: <585816.patch.4aa174a550be@nixpkgs.nixlore.dev>
In-Reply-To: <585816@nixpkgs.nixlore.dev>
References: <585816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585816/commits/4aa174a550be379055d5a6c2d26e22ce46cda02c
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin the upstream revision declaring GNOME 51 support. There is no GNOME 51 release tag yet.

https://github.com/p-e-w/argos/compare/GNOME-50...b479bdd5858655652897b91debaf927b56df8022

Assisted-by: Copilot SDK in VS Code (Copilot Fusion)

Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
---
 pkgs/desktops/gnome/extensions/argos/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
index e76e1b7fc90b..a45826d9cf5a 100644
--- a/pkgs/desktops/gnome/extensions/argos/default.nix
+++ b/pkgs/desktops/gnome/extensions/argos/default.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "argos";
-  version = "50";
+  version = "50-unstable-2026-10-19";
 
   src = fetchFromGitHub {
     owner = "p-e-w";
     repo = "argos";
-    tag = "GNOME-50";
-    hash = "sha256-KwW4Hzp+0TqFU1ygPURNbbT+ZzQN7eocn2R4IJFmNZQ=";
+    rev = "b479bdd5858655652897b91debaf927b56df8022";
+    hash = "sha256-ZwGzts6It6D6RLlkE2GD7YZneSo53B4L2wLxmXp9vGg=";
   };
 
   installPhase = ''
