From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-rust-analyzer: 0-unstable-2026-11-05 -> 0-unstable-2026-11-17
Date: Tue, 17 Nov 2026 23:01:00 +0000
Message-ID: <589674.patch.43ab4383d27d@nixpkgs.nixlore.dev>
In-Reply-To: <589674@nixpkgs.nixlore.dev>
References: <589674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589674/commits/43ab4383d27dbb7bd91842599f10b193e36f932c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-rust-analyzer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coc-rust-analyzer/package.nix b/pkgs/by-name/co/coc-rust-analyzer/package.nix
index ad9b0762d554..7114698769b7 100644
--- a/pkgs/by-name/co/coc-rust-analyzer/package.nix
+++ b/pkgs/by-name/co/coc-rust-analyzer/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage {
   pname = "coc-rust-analyzer";
-  version = "0-unstable-2026-11-05";
+  version = "0-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "fannheyward";
     repo = "coc-rust-analyzer";
-    rev = "c0da93cce1a258104a6358aa84cc32472338e498";
-    hash = "sha256-1OJYCfafE2BDsBDNtVyXGz66tnnnIOl4Hd7aKQs2z5k=";
+    rev = "1f83ef5cfa13b9e0e3e6bcfdc3ee52b00de463a6";
+    hash = "sha256-z5wcFL57grDE18LUIvL8C2X7xD4MY1wby3yYHxm94qI=";
   };
 
   npmDepsHash = "sha256-CLS6NyA2q0PDACqp5N/29PhhrxDb/D4aAAWFgmRW/co=";
