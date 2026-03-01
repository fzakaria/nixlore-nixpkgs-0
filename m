From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woeusb-ng: fix unstable version
Date: Sun, 01 Mar 2026 22:08:02 +0000
Message-ID: <495629.patch.111137d1a21d@nixpkgs.nixlore.dev>
In-Reply-To: <495629@nixpkgs.nixlore.dev>
References: <495629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495629/commits/111137d1a21d1d32db973d150f5c48a282654039
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
index a68853dd6e4f..1835ba1fc9f5 100644
--- a/pkgs/by-name/wo/woeusb-ng/package.nix
+++ b/pkgs/by-name/wo/woeusb-ng/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "woeusb-ng";
-  version = "0.2.12-unstable-2026-01-25";
+  version = "0.2.13-unstable-2026-01-25";
   pyproject = true;
 
   src = fetchFromGitHub {
