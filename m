From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcpkg-tool-unwrapped: 2026-10-29 -> 2026-11-30
Date: Tue, 01 Dec 2026 15:13:37 +0000
Message-ID: <596142.patch.f382ce04892d@nixpkgs.nixlore.dev>
In-Reply-To: <596142@nixpkgs.nixlore.dev>
References: <596142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596142/commits/f382ce04892da67fb3570a7ab8d92ff5c532fe51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg-tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 65144a9150db..44e64703f335 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -24,13 +24,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vcpkg-tool";
-  version = "2026-10-29";
+  version = "2026-11-30";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "vcpkg-tool";
     rev = finalAttrs.version;
-    hash = "sha256-+c8NATDp9cQJnCfaudlF4OzkM21yYSIIGqyTLQgp+B0=";
+    hash = "sha256-oAu4PhMAYYWdGNWOTD9VCs2XUQxrx0Epny6+znHF/xM=";
   };
 
   nativeBuildInputs = [
