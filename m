From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akku: 1.1.0-unstable-2026-09-13 -> 1.2.0-unstable-2026-10-25
Date: Tue, 13 Oct 2026 03:11:15 +0000
Message-ID: <573464.patch.fe1437004f33@nixpkgs.nixlore.dev>
In-Reply-To: <573464@nixpkgs.nixlore.dev>
References: <573464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573464/commits/fe1437004f33f8bb9ac19c189551cfc403c98ddc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/akku/akku.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/akku/akku.nix b/pkgs/tools/package-management/akku/akku.nix
index 6ea880166bb7..33a5e5ab8829 100644
--- a/pkgs/tools/package-management/akku/akku.nix
+++ b/pkgs/tools/package-management/akku/akku.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "akku";
-  version = "1.1.0-unstable-2026-09-13";
+  version = "1.2.0-unstable-2026-10-25";
 
   src = fetchFromGitLab {
     owner = "akkuscm";
     repo = "akku";
-    rev = "c37e3e9e320cf9ab363eaf557771c95a4dbb55b6";
-    hash = "sha256-AhdbhAO1etkyyFyHevnq5dBX8q/3mHy7lF0Keo84x2U=";
+    rev = "4e734dfce6baa4f92ce17a40fb49db9abe58c0fa";
+    hash = "sha256-BTLSitWx078/IufWGk4V46IPmFVm5eh3+tHV6uSV+pI=";
   };
 
   nativeBuildInputs = [
