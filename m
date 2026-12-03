From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civo: 1.6.1 -> 1.6.2
Date: Thu, 03 Dec 2026 02:47:18 +0000
Message-ID: <596894.patch.b2cfc1b1322d@nixpkgs.nixlore.dev>
In-Reply-To: <596894@nixpkgs.nixlore.dev>
References: <596894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596894/commits/b2cfc1b1322d804bfc5f8ed53581d4dac50dffe0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civo/package.nix b/pkgs/by-name/ci/civo/package.nix
index 695d9194e72b..f8673188bbec 100644
--- a/pkgs/by-name/ci/civo/package.nix
+++ b/pkgs/by-name/ci/civo/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "civo";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "civo";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-rKDY4AF43cWdrQEEu0go6LXt+6jUawUgJshg4tg5yv0=";
+    hash = "sha256-8/yHRWuW9iZE4ncIrU9F+iKeG6ANBKvrj1mkUrvbGAg=";
   };
 
-  vendorHash = "sha256-3SULs0LKzJQ2NZYINHRHRoirYqTDdvTWz2o1PZ/Vd6g=";
+  vendorHash = "sha256-EpPqNCgpRH+LEdMcXEA4xejKVF7UUke9xiRsZrPms7c=";
 
   nativeBuildInputs = [ installShellFiles ];
 
