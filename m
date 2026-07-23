From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wgcf: 2.2.31 -> 2.2.32
Date: Thu, 23 Jul 2026 18:48:27 +0000
Message-ID: <544961.patch.ef91ab13baf7@nixpkgs.nixlore.dev>
In-Reply-To: <544961@nixpkgs.nixlore.dev>
References: <544961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544961/commits/ef91ab13baf7ab246a24a5f86febc59af8df5cfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wgcf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wg/wgcf/package.nix b/pkgs/by-name/wg/wgcf/package.nix
index 420cc327339b..457101b3126a 100644
--- a/pkgs/by-name/wg/wgcf/package.nix
+++ b/pkgs/by-name/wg/wgcf/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "wgcf";
-  version = "2.2.31";
+  version = "2.2.32";
 
   src = fetchFromGitHub {
     owner = "ViRb3";
     repo = "wgcf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G/qyCc43tjcWtR/GD0DtTq3TZY4MmitQhTQbpruhCKw=";
+    hash = "sha256-SZBDdN1SgMVoPlsv7iopeDdUArYlnRtQG1hbcRr6vac=";
   };
 
   subPackages = ".";
 
-  vendorHash = "sha256-0KuMWUHxfnfj60PR02JQ9Ajk4czC9ggUVEspOxH8JQk=";
+  vendorHash = "sha256-NqFZzrV+1BN2zPVBO3V/sr2AEQVtuYbzqqZgF0r1tFU=";
 
   meta = {
     description = "Cross-platform, unofficial CLI for Cloudflare Warp";
