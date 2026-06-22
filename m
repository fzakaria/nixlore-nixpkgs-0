From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypaper: 2.7-unstable-2026-01-13 -> 2.8
Date: Mon, 22 Jun 2026 03:32:36 +0000
Message-ID: <534116.patch.6281e0d2a2e6@nixpkgs.nixlore.dev>
In-Reply-To: <534116@nixpkgs.nixlore.dev>
References: <534116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534116/commits/6281e0d2a2e6c32f5294c1d45c0d48bd2858866d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc368c6adc589bcffdbd75f388ba5bc06926b6f2)
---
 pkgs/by-name/wa/waypaper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index e9c842d436e9..94fe078ea704 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "waypaper";
-  version = "2.7-unstable-2026-01-13";
+  version = "2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
