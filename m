From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirrorbits: 0.6 -> 0.6.1
Date: Sat, 16 Aug 2025 07:52:47 +0000
Message-ID: <434167.patch.d1bf677d6a6b@nixpkgs.nixlore.dev>
In-Reply-To: <434167@nixpkgs.nixlore.dev>
References: <434167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434167/commits/d1bf677d6a6b756cbaff51ea2e64c05d663c7457
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mirrorbits/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mirrorbits/package.nix b/pkgs/by-name/mi/mirrorbits/package.nix
index 384ee2c1ca51..5f3ee1294e9c 100644
--- a/pkgs/by-name/mi/mirrorbits/package.nix
+++ b/pkgs/by-name/mi/mirrorbits/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mirrorbits";
-  version = "0.6";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "etix";
     repo = "mirrorbits";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-99eOfVSlGIEzNm+0gI/y0+UPd+dnZiGzaHlkqUNtO1U=";
+    hash = "sha256-PqPE/PgIyQylbYoABC/saxLF83XjgRAS0QimragJ8P8=";
   };
 
   postPatch = ''
