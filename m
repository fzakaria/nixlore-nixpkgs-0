From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ft2-clone: 2.29 -> 2.30
Date: Tue, 01 Dec 2026 00:39:47 +0000
Message-ID: <595884.patch.365f227d97a4@nixpkgs.nixlore.dev>
In-Reply-To: <595884@nixpkgs.nixlore.dev>
References: <595884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595884/commits/365f227d97a4e9060d2b3113ba7b46a8ee691b49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ft2-clone/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ft/ft2-clone/package.nix b/pkgs/by-name/ft/ft2-clone/package.nix
index d17b80b9ce86..119503f2872e 100644
--- a/pkgs/by-name/ft/ft2-clone/package.nix
+++ b/pkgs/by-name/ft/ft2-clone/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ft2-clone";
-  version = "2.29";
+  version = "2.30";
 
   src = fetchFromGitHub {
     owner = "8bitbubsy";
     repo = "ft2-clone";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jko0y7Y8d+5wicCis+PZrEayl/DuOE/RS9SLyS6/vGk=";
+    hash = "sha256-ypUInMvJENgw4/DoX0iG5NczknU1NiQU8agRn6T0xRs=";
   };
 
   nativeBuildInputs = [ cmake ];
