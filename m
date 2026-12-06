From: "tenebris" <nomadapiercing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] godot-mcp: 0-unstable-2026-01-30 -> 0-unstable-2026-04-16
Date: Sun, 06 Dec 2026 17:28:32 +0000
Message-ID: <598381.patch.4b3553e200eb@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/4b3553e200ebdc7488a67def9ef2e208a5e2299f
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/go/godot-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/godot-mcp/package.nix b/pkgs/by-name/go/godot-mcp/package.nix
index 2c079ec04153..a9096a75281f 100644
--- a/pkgs/by-name/go/godot-mcp/package.nix
+++ b/pkgs/by-name/go/godot-mcp/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage {
   pname = "godot-mcp";
-  version = "0-unstable-2026-01-30";
+  version = "0-unstable-2026-04-16";
 
   src = fetchFromGitHub {
     owner = "Coding-Solo";
     repo = "godot-mcp";
-    rev = "f341234dfe44613e1d48fe4fbc8bfb9bf2e8e9eb";
-    hash = "sha256-cUGaO+6zP+3oUuB4Ni1HfBkb7QVxk9tznUkoxfQqH+s=";
+    rev = "1209744fad78f3998f98c7394fd0f6ef50da5281";
+    hash = "sha256-WeGckXIW2DPZ1V3FWU0b4WS2VDPJdyo/+trdoHgj1Pg=";
   };
 
   npmDepsHash = "sha256-9F2QW8+IQiL+qZ4EXSq1pgk3DMmES8aAP3CAwL+fDfc=";
