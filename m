From: "MylesBolton" <github@mylesbolton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/by-name/ke/keeper-desktop/package.nix
Date: Thu, 19 Feb 2026 22:51:29 +0000
Message-ID: <492287.patch.7ea77d588178@nixpkgs.nixlore.dev>
In-Reply-To: <492287@nixpkgs.nixlore.dev>
References: <492287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492287/commits/7ea77d588178f7ad5f44aa96e2c028865d1e845d
X-GitHub-Login: MylesBolton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/ke/keeper-desktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keeper-desktop/package.nix b/pkgs/by-name/ke/keeper-desktop/package.nix
index 5c75d0083ba2..e129a0022232 100644
--- a/pkgs/by-name/ke/keeper-desktop/package.nix
+++ b/pkgs/by-name/ke/keeper-desktop/package.nix
@@ -36,7 +36,8 @@
 stdenv.mkDerivation rec {
   pname = "keeper-password-manager-desktop";
   version = "17.5.0";
-
+  __structuredAttrs = true;
+  
   src = fetchurl {
     url = "https://www.keepersecurity.com/desktop_electron/Linux/repo/deb/keeperpasswordmanager_${version}_amd64.deb";
     hash = "sha256-aezUmacR4FcGRLM/tLpLAnCmt0hWilFLL20NwMPDI/o=";
