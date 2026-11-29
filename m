From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmiexec-pro: 0.4.1-unstable-2026-03-24 -> 0.4.1
Date: Sun, 29 Nov 2026 13:13:54 +0000
Message-ID: <595032.patch.792de33bc5e6@nixpkgs.nixlore.dev>
In-Reply-To: <595032@nixpkgs.nixlore.dev>
References: <595032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595032/commits/792de33bc5e65f841a32c48b29adb9ca0743fc76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmiexec-pro/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wm/wmiexec-pro/package.nix b/pkgs/by-name/wm/wmiexec-pro/package.nix
index ead1cde3b0dc..cd58c0ce9295 100644
--- a/pkgs/by-name/wm/wmiexec-pro/package.nix
+++ b/pkgs/by-name/wm/wmiexec-pro/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wmiexec-pro";
-  version = "0.4.1-unstable-2026-03-24";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
