From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tar2ext4: 0.14.1 -> 0.15.0
Date: Fri, 16 Oct 2026 07:02:51 +0000
Message-ID: <574734.patch.1ea47caf999d@nixpkgs.nixlore.dev>
In-Reply-To: <574734@nixpkgs.nixlore.dev>
References: <574734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574734/commits/1ea47caf999d8d7a7cfced3008e3a152f8eba049
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tar2ext4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tar2ext4/package.nix b/pkgs/by-name/ta/tar2ext4/package.nix
index 9300227c8dfd..16f656ce7333 100644
--- a/pkgs/by-name/ta/tar2ext4/package.nix
+++ b/pkgs/by-name/ta/tar2ext4/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "tar2ext4";
-  version = "0.14.1";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "hcsshim";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-n/YYajbQo+s1ssPAbS4gUdFYBHNmoNBKcEM/kcAZR94=";
+    sha256 = "sha256-Jl0Iiojc4Z20MQKKkjKDC3b6ZR6JXGfTWro9EWNXWjY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cmd/tar2ext4";
