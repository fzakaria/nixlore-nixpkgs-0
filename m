From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getdata: 0.11.0 -> 0.12.0
Date: Tue, 24 Feb 2026 07:21:01 +0000
Message-ID: <493584.patch.4a511357126a@nixpkgs.nixlore.dev>
In-Reply-To: <493584@nixpkgs.nixlore.dev>
References: <493584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493584/commits/4a511357126ab73d95d67c609453447a6e20fee2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/getdata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/getdata/package.nix b/pkgs/by-name/ge/getdata/package.nix
index b66f8c179e60..d7cdea60e21a 100644
--- a/pkgs/by-name/ge/getdata/package.nix
+++ b/pkgs/by-name/ge/getdata/package.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "getdata";
-  version = "0.11.0";
+  version = "0.12.0";
   src = fetchFromGitHub {
     owner = "ketiltrout";
     repo = "getdata";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fuFakbkxDwDp6Z9VITPIB8NiYRSp98Ub1y5SC6W5S1E=";
+    sha256 = "sha256-WwWUfzeTZaW+PDLHIjZia0eXg9zrxqM5O0GYWNX6zMY=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
