From: "evplus" <positiveev@noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gokrazy: 0-unstable-2025-10-03 0-unstable-2026-01-09
Date: Sun, 05 Oct 2025 17:43:22 +0000
Message-ID: <448912.patch.f069d98195fd@nixpkgs.nixlore.dev>
In-Reply-To: <448912@nixpkgs.nixlore.dev>
References: <448912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448912/commits/f069d98195fd08a404c719617dbf2164a80cf818
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gokrazy/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gokrazy/package.nix b/pkgs/by-name/go/gokrazy/package.nix
index f0bcd8a3766c..6d5b45bebfcf 100644
--- a/pkgs/by-name/go/gokrazy/package.nix
+++ b/pkgs/by-name/go/gokrazy/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "gokrazy";
-  version = "0-unstable-2025-10-03";
+  version = "0-unstable-2026-01-09";
 
   src = fetchFromGitHub {
     owner = "gokrazy";
     repo = "tools";
-    rev = "9a9519186b1b166c83808face703d256713017b7";
-    hash = "sha256-mKbk/02ZFWYmAIbwEY6Pol0XEEDPf7T7VP7PVZhkYPc=";
+    rev = "8ed49b4fafc72841e5a087362d719eb8a648db9b";
+    hash = "sha256-VxRX94vmzVGt4KwC+0T/I8XCKdmftoDTLeYMISLsHoA=";
   };
 
-  vendorHash = "sha256-nmLj8uYdaUC2CBlmj+kGbBCAicVyhDmG9GnILqzmtK0=";
+  vendorHash = "sha256-Khvk7Q0HVyhCg4jMvjVQdSXHRq2uuv2wHszcDTTV3qk=";
 
   ldflags = [
     "-s"
