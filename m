From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attyx: 0.4.5 -> 0.4.7
Date: Fri, 19 Jun 2026 09:32:23 +0000
Message-ID: <533240.patch.b566438bb9f8@nixpkgs.nixlore.dev>
In-Reply-To: <533240@nixpkgs.nixlore.dev>
References: <533240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533240/commits/b566438bb9f89dfd83872616620c33ae2c279c85
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attyx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/attyx/package.nix b/pkgs/by-name/at/attyx/package.nix
index 81fe0f14851d..4cdef7d950fc 100644
--- a/pkgs/by-name/at/attyx/package.nix
+++ b/pkgs/by-name/at/attyx/package.nix
@@ -18,13 +18,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "attyx";
-  version = "0.4.5";
+  version = "0.4.7";
 
   src = fetchFromGitHub {
     owner = "semos-labs";
     repo = "attyx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9/Zl6IrgrT8vHYllCKb977Ar5QRYQiXDmK/g+4YWcqM=";
+    hash = "sha256-WQzMV2m5kVVVZnqvCgZuPX+BEmpeCBwaSKcvPXGNBIQ=";
   };
 
   deps = callPackage ./build.zig.zon.nix { };
