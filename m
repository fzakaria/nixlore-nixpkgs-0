From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmod: split man output
Date: Thu, 22 Jan 2026 12:11:44 +0000
Message-ID: <482659.patch.e56dcea6abc8@nixpkgs.nixlore.dev>
In-Reply-To: <482659@nixpkgs.nixlore.dev>
References: <482659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482659/commits/e56dcea6abc8733167013cf1411c030630360e09
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
index f539ceca14e3..db54fef50e34 100644
--- a/pkgs/os-specific/linux/kmod/default.nix
+++ b/pkgs/os-specific/linux/kmod/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
 
   outputs = [
     "out"
+    "man"
     "dev"
     "lib"
   ]
