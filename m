From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] lazycli: 0.1.15 -> 0.1.15-unstable-2022-11-15
Date: Sun, 23 Aug 2026 12:31:54 +0000
Message-ID: <555730.patch.a35e4ad4c68e@nixpkgs.nixlore.dev>
In-Reply-To: <555730@nixpkgs.nixlore.dev>
References: <555730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555730/commits/a35e4ad4c68e86df14aabc6d98c7fa4683ab7752
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazycli/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/la/lazycli/package.nix b/pkgs/by-name/la/lazycli/package.nix
index 19c678b8fb2e..577754fc5d3f 100644
--- a/pkgs/by-name/la/lazycli/package.nix
+++ b/pkgs/by-name/la/lazycli/package.nix
@@ -6,21 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lazycli";
-  version = "0.1.15";
+  version = "0.1.15-unstable-2022-11-15";
 
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "lazycli";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1qq167hc7pp9l0m40ysphfljakmm8hjjnhpldvb0kbc825h0z8z5";
+    rev = "40c32e74b406152404375e58dbef4036d3ab3197";
+    hash = "sha256-k/iPcxVuLZhveVkFaeMMLASHCB+Ccrxr8mwPNqfknvQ=";
   };
 
-  cargoHash = "sha256-L6qY1yu+8L7DajX//Yov0KgI2bR8yipSzbZC2c+LZZs=";
-
-  checkFlags = [
-    # currently broken: https://github.com/jesseduffield/lazycli/pull/20
-    "--skip=command::test_run_command_fail"
-  ];
+  cargoHash = "sha256-DSff1jJ+0W7+Ul+3D2DVe0XTKObyuJ0APU5UbrfHSFA=";
 
   meta = {
     description = "Tool to static turn CLI commands into TUIs";
