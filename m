From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbted: 1.5.2-unstable-2026-02-27 -> 1.5.2
Date: Tue, 03 Mar 2026 12:34:00 +0000
Message-ID: <496200.patch.dac4cf096b31@nixpkgs.nixlore.dev>
In-Reply-To: <496200@nixpkgs.nixlore.dev>
References: <496200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496200/commits/dac4cf096b31c35419bd99103059ea21b4369104
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbted/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nb/nbted/package.nix b/pkgs/by-name/nb/nbted/package.nix
index 93caf4fa8d13..1f1c86f3bafd 100644
--- a/pkgs/by-name/nb/nbted/package.nix
+++ b/pkgs/by-name/nb/nbted/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nbted";
-  version = "1.5.2-unstable-2026-02-27";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "C4K3";
