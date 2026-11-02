From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yap: 8.0.1-unstable-2025-10-27 -> 8.0.2-unstable-2026-10-28
Date: Mon, 02 Nov 2026 15:09:56 +0000
Message-ID: <582273.patch.67c432181ae5@nixpkgs.nixlore.dev>
In-Reply-To: <582273@nixpkgs.nixlore.dev>
References: <582273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582273/commits/67c432181ae5eb62a749ad4310422e9d01ec0943
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yap/package.nix b/pkgs/by-name/ya/yap/package.nix
index e8f14777bd45..fb0e3dfef3c2 100644
--- a/pkgs/by-name/ya/yap/package.nix
+++ b/pkgs/by-name/ya/yap/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "yap";
-  version = "8.0.1-unstable-2025-10-27";
+  version = "8.0.2-unstable-2026-10-28";
 
   src = fetchFromGitHub {
     owner = "vscosta";
     repo = "yap";
-    rev = "d5ef32dec671e8d1bc7465e3d2ecdf468c568f16";
-    hash = "sha256-aNA7OV+UjdcCL5Ia2tzPgDLcn6/bzvKfdk2aWk300zk=";
+    rev = "18cee3ed23055912414ec906d63971da919f8e28";
+    hash = "sha256-NSeQqtiGg0HCC48zjTa4ddsL2eLOXmdGRQ5FA/k7iL4=";
   };
 
   nativeBuildInputs = [
