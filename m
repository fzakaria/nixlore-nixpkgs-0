From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk-io: 1.3.4 -> 1.3.5
Date: Fri, 09 Oct 2026 09:22:47 +0000
Message-ID: <572069.patch.d3c5a90921af@nixpkgs.nixlore.dev>
In-Reply-To: <572069@nixpkgs.nixlore.dev>
References: <572069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572069/commits/d3c5a90921af6678ee23b3fec9d57fbf10ef10c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-io/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trunk-io/package.nix b/pkgs/by-name/tr/trunk-io/package.nix
index 58752dd1f72b..13c732d8956c 100644
--- a/pkgs/by-name/tr/trunk-io/package.nix
+++ b/pkgs/by-name/tr/trunk-io/package.nix
@@ -6,14 +6,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trunk-io";
-  version = "1.3.4";
+  version = "1.3.5";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://trunk.io/releases/launcher/${finalAttrs.version}/trunk";
-    hash = "sha256-ifvdjHtjZJ7rFHlBV1e4mJA8BB5ztJt4Ao29ZOyjCHo=";
+    hash = "sha256-cA+Lvt/SJllZmeoiArmnr3W6g5jdcR9fFZ9bu6bL8yI=";
   };
 
   dontUnpack = true;
