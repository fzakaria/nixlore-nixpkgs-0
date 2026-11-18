From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] act: 0.2.97 -> 0.2.98
Date: Wed, 18 Nov 2026 08:22:43 +0000
Message-ID: <589812.patch.20b2f1883d33@nixpkgs.nixlore.dev>
In-Reply-To: <589812@nixpkgs.nixlore.dev>
References: <589812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589812/commits/20b2f1883d336a505e5e0c36408ca5e98de6d009
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nektos/act/compare/v0.2.97...v0.2.98

Changelog: https://github.com/nektos/act/releases/tag/v0.2.98
---
 pkgs/by-name/ac/act/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index e7c36f280636..afefaa14052a 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -8,13 +8,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "act";
-  version = "0.2.97";
+  version = "0.2.98";
 
   src = fetchFromGitHub {
     owner = "nektos";
     repo = "act";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sVwFJGeKb/+gA2fI72Nzwgg6iz0RoDS8gK56aWRmdCw=";
+    hash = "sha256-lKQF3+jFiJETpzmeackmqDIaNYeFJ7aedxf8H72E5xA=";
   };
 
   vendorHash = "sha256-swbESCLfvFlfpzVDhECGbwmrs8g3GgFisLJXfraytro=";
