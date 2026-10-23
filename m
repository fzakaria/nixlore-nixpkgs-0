From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonoscli: 0.3.4 -> 0.3.5
Date: Fri, 23 Oct 2026 19:35:30 +0000
Message-ID: <578015.patch.c03b4c1a7368@nixpkgs.nixlore.dev>
In-Reply-To: <578015@nixpkgs.nixlore.dev>
References: <578015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578015/commits/c03b4c1a7368c121e25202dbf5927d3f7db4a25b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonoscli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sonoscli/package.nix b/pkgs/by-name/so/sonoscli/package.nix
index 1da58b216401..3966c4ccd822 100644
--- a/pkgs/by-name/so/sonoscli/package.nix
+++ b/pkgs/by-name/so/sonoscli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "sonoscli";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchFromGitHub {
     owner = "steipete";
     repo = "sonoscli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rUdBfLTtfrtwcmDdJ9rtPfjiJDx1Wf3KS6JVtW4/Tt0=";
+    hash = "sha256-d9CJgACzEUDy3h/HKv48iKftIzWl8GY3UO/z5VL3TIU=";
   };
 
   vendorHash = "sha256-9jK3jKbFp+5WSQfMbNzwIB55bC5KScZOaFHItffTF00=";
