From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pv-migrate: 3.7.0 -> 3.8.0
Date: Tue, 01 Dec 2026 06:29:44 +0000
Message-ID: <595965.patch.5add644cad02@nixpkgs.nixlore.dev>
In-Reply-To: <595965@nixpkgs.nixlore.dev>
References: <595965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595965/commits/5add644cad028f81e39be3d45f0804c4d5fd4b9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pv-migrate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pv/pv-migrate/package.nix b/pkgs/by-name/pv/pv-migrate/package.nix
index 4c18b6adedfb..d1bf88c8d362 100644
--- a/pkgs/by-name/pv/pv-migrate/package.nix
+++ b/pkgs/by-name/pv/pv-migrate/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "pv-migrate";
-  version = "3.7.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "utkuozdemir";
     repo = "pv-migrate";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-secoT/SyL9YX5jyCtXHg7UlGnOWiVhWrejHw1FluYbs=";
+    sha256 = "sha256-DnSyLU0je/hQiz7LoXOd9hKxtbP1vD9L72/MSfLVlEg=";
   };
 
   subPackages = [ "cmd/pv-migrate" ];
 
-  vendorHash = "sha256-mEgcw9B/V3/4aXQvZhccTOdmv5vKLmO0TI0qgx6oMCQ=";
+  vendorHash = "sha256-Fu4NPgHlBuU5dHu7IYFdO391DLu+usx5MmTJ7wRsI7A=";
 
   ldflags = [
     "-s"
