From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] ovn: add booxter as maintainer
Date: Fri, 12 Sep 2025 02:25:59 +0000
Message-ID: <442257.patch.05fa15c83afb@nixpkgs.nixlore.dev>
In-Reply-To: <442257@nixpkgs.nixlore.dev>
References: <442257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442257/commits/05fa15c83afb82a7115c07ffc9918b84c746f098
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested in maintaining the package, and I'm a long time
contributor to the upstream project and know how to deal with build
system, test suite etc.
---
 pkgs/by-name/ov/ovn/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 4c7cec045fc0..f73fccecb873 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -125,7 +125,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.ovn.org";
     changelog = "https://github.com/ovn-org/ovn/blob/refs/tags/${finalAttrs.src.tag}/NEWS";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ adamcstephens ];
+    maintainers = with lib.maintainers; [
+      adamcstephens
+      booxter
+    ];
     platforms = lib.platforms.linux;
   };
 })
