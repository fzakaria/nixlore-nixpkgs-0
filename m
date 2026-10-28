From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lua51Packages.luarocks-nix: nix_v3.5.0-1-unstable-2026-03-31 -> 0-unstable-2026-10-18
Date: Wed, 28 Oct 2026 12:28:39 +0000
Message-ID: <580032.patch.acb38f89cf5d@nixpkgs.nixlore.dev>
In-Reply-To: <580032@nixpkgs.nixlore.dev>
References: <580032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580032/commits/acb38f89cf5de6e8d7e62a2f2dd348b7ae7e3eb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/luarocks/luarocks-nix.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
index 684c102401f6..93cf2a479af6 100644
--- a/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
+++ b/pkgs/development/tools/misc/luarocks/luarocks-nix.nix
@@ -8,13 +8,13 @@
 
 luarocks_bootstrap.overrideAttrs (old: {
   pname = "luarocks-nix";
-  version = "nix_v3.5.0-1-unstable-2026-03-31";
+  version = "0-unstable-2026-10-18";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "luarocks-nix";
-    rev = "3a9f4bff6cdda670f866fb9f755d548a714f680a";
-    hash = "sha256-6DLy1scf6K1fWDgrORcd1gtymgxtPwwAMIzMG2Bn1Pw=";
+    rev = "a3cb5421f9a107c0d24e0d62becef4c3494ad8e0";
+    hash = "sha256-1Nyzy5Z7WmIiaxaaUWWSnPPdvS4ghXU5wULguiOSlcs=";
   };
 
   propagatedNativeBuildInputs = old.propagatedNativeBuildInputs ++ [
