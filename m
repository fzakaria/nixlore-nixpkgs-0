From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dupeguru: 4.3.1-unstable-2026-01-06 -> 4.3.1
Date: Sun, 10 May 2026 18:06:12 +0000
Message-ID: <518785.patch.22f3eaeba158@nixpkgs.nixlore.dev>
In-Reply-To: <518785@nixpkgs.nixlore.dev>
References: <518785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518785/commits/22f3eaeba1586d630777e451c6bffe8eca090479
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dupeguru/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/du/dupeguru/package.nix b/pkgs/by-name/du/dupeguru/package.nix
index beafc8424f88..3da4dfaa2386 100644
--- a/pkgs/by-name/du/dupeguru/package.nix
+++ b/pkgs/by-name/du/dupeguru/package.nix
@@ -9,7 +9,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dupeguru";
-  version = "4.3.1-unstable-2026-01-06";
+  version = "4.3.1";
 
   pyproject = false;
 
