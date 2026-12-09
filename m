From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-rust-analyzer: 0-unstable-2026-11-17 -> 0-unstable-2026-12-01
Date: Wed, 09 Dec 2026 06:59:37 +0000
Message-ID: <599715.patch.ffee8d6f966f@nixpkgs.nixlore.dev>
In-Reply-To: <599715@nixpkgs.nixlore.dev>
References: <599715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599715/commits/ffee8d6f966fbcf8db0176c4e0084d5497a925aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-rust-analyzer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coc-rust-analyzer/package.nix b/pkgs/by-name/co/coc-rust-analyzer/package.nix
index 7114698769b7..d6de2239d325 100644
--- a/pkgs/by-name/co/coc-rust-analyzer/package.nix
+++ b/pkgs/by-name/co/coc-rust-analyzer/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage {
   pname = "coc-rust-analyzer";
-  version = "0-unstable-2026-11-17";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-rust-analyzer";
-    rev = "1f83ef5cfa13b9e0e3e6bcfdc3ee52b00de463a6";
-    hash = "sha256-z5wcFL57grDE18LUIvL8C2X7xD4MY1wby3yYHxm94qI=";
+    rev = "2763eea1bacfe11316f1b6289f7e7742ed2c7e99";
+    hash = "sha256-oEkQECXfRhl7EhpvDWtKa9YK7Gur70KUsr3Ta1Jd3mA=";
   };
 
-  npmDepsHash = "sha256-CLS6NyA2q0PDACqp5N/29PhhrxDb/D4aAAWFgmRW/co=";
+  npmDepsHash = "sha256-fDOxgUB5aZgKsHwcBQqCVH1MAGHHZyzwnNm32nR19eY=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
