From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libserdes: 8.3.0 -> 8.4.1
Date: Thu, 26 Nov 2026 17:52:40 +0000
Message-ID: <593741.patch.9c51b676e044@nixpkgs.nixlore.dev>
In-Reply-To: <593741@nixpkgs.nixlore.dev>
References: <593741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593741/commits/9c51b676e044f9138d2f82c4921408331a096c83
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libserdes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libserdes/package.nix b/pkgs/by-name/li/libserdes/package.nix
index 2d0de9342dd6..b481666dcb97 100644
--- a/pkgs/by-name/li/libserdes/package.nix
+++ b/pkgs/by-name/li/libserdes/package.nix
@@ -14,12 +14,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libserdes";
-  version = "8.3.0";
+  version = "8.4.1";
 
   src = fetchFromGitHub {
     owner = "confluentinc";
     repo = "libserdes";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zEBJD7DOhpxfkAPypCZhygA6uaXIdK4yXZtDiuGA5Yg=";
   };
 
