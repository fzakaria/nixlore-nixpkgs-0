From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyprland-config: 0.9.16 -> 0.9.18
Date: Fri, 02 Oct 2026 08:24:04 +0000
Message-ID: <569351.patch.3bab8469076c@nixpkgs.nixlore.dev>
In-Reply-To: <569351@nixpkgs.nixlore.dev>
References: <569351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569351/commits/3bab8469076c1bf353d921302ee7d5e626619ff3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyprland-config/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyprland-config/default.nix b/pkgs/development/python-modules/hyprland-config/default.nix
index 84020f5a2e8d..ce301f11e1f0 100644
--- a/pkgs/development/python-modules/hyprland-config/default.nix
+++ b/pkgs/development/python-modules/hyprland-config/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hyprland-config";
-  version = "0.9.16";
+  version = "0.9.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlueManCZ";
     repo = "hyprland-config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wfxZqqBdA4P8uBuuFpr0MlmeSGg0jkUwkENqYiPdhHA=";
+    hash = "sha256-SL7ZZWraRpkDNR9jE4DZx6arFRdRnjZKYfFHdZrEeZQ=";
   };
 
   # The Lua reader shells out to an interpreter it looks up on PATH at runtime.
