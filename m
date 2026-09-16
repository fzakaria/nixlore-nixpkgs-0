From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.zenpower: 0.5.0-unstable-2026-01-07 -> 0.5.0
Date: Wed, 16 Sep 2026 05:29:04 +0000
Message-ID: <563775.patch.1f0dd1745ca4@nixpkgs.nixlore.dev>
In-Reply-To: <563775@nixpkgs.nixlore.dev>
References: <563775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563775/commits/1f0dd1745ca432633d0257c2918fd5cfe92c3a37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zenpower/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
index 3725f847f972..0c39ad27164d 100644
--- a/pkgs/os-specific/linux/zenpower/default.nix
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "zenpower5";
-  version = "0.5.0-unstable-2026-01-07";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "mattkeenan";
