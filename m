From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woeusb-ng: 0.2.12-unstable-2026-01-25 -> 0.2.12
Date: Mon, 09 Feb 2026 04:30:18 +0000
Message-ID: <488587.patch.2cc37746e159@nixpkgs.nixlore.dev>
In-Reply-To: <488587@nixpkgs.nixlore.dev>
References: <488587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488587/commits/2cc37746e1590785bfb0f81fc2ef822f0900d5c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
index a68853dd6e4f..41de04c3b257 100644
--- a/pkgs/by-name/wo/woeusb-ng/package.nix
+++ b/pkgs/by-name/wo/woeusb-ng/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "woeusb-ng";
-  version = "0.2.12-unstable-2026-01-25";
+  version = "0.2.12";
   pyproject = true;
 
   src = fetchFromGitHub {
