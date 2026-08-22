From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hyprland-schema: 0.7.0 -> 0.7.1
Date: Sat, 22 Aug 2026 07:37:20 +0000
Message-ID: <555313.patch.25e5f05a16f3@nixpkgs.nixlore.dev>
In-Reply-To: <555313@nixpkgs.nixlore.dev>
References: <555313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555313/commits/25e5f05a16f301f29f3b720bcbf3ee74fa20ec67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hyprland-schema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hyprland-schema/default.nix b/pkgs/development/python-modules/hyprland-schema/default.nix
index 10d618b86c0a..07fd86860de0 100644
--- a/pkgs/development/python-modules/hyprland-schema/default.nix
+++ b/pkgs/development/python-modules/hyprland-schema/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hyprland-schema";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlueManCZ";
     repo = "hyprland-schema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5wm21kpn7Car4hntm+ZYG0xdRBpfbwI57yCBmoHmooQ=";
+    hash = "sha256-36nSnuiWtJeCGcxJB2hNlbWEd0t2Ke5hhsUJddoap+w=";
   };
 
   build-system = [ hatchling ];
