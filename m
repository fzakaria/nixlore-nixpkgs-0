From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroncal: 0.15.1 -> 0.17.4
Date: Sun, 01 Nov 2026 23:17:21 +0000
Message-ID: <581994.patch.16c7181f42ee@nixpkgs.nixlore.dev>
In-Reply-To: <581994@nixpkgs.nixlore.dev>
References: <581994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581994/commits/16c7181f42ee20bc0a048ab08a3934c2734777a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroncal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
index f353043914ed..029a49651fd3 100644
--- a/pkgs/by-name/ch/chroncal/package.nix
+++ b/pkgs/by-name/ch/chroncal/package.nix
@@ -9,14 +9,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "chroncal";
-  version = "0.15.1";
+  version = "0.17.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DouglasdeMoura";
     repo = "chroncal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n0MMGJ+l3xCECJIxBWmGdrlK/3oCJ7LTcSoCJEGRMXs=";
+    hash = "sha256-fNYEkgCUpnQYgiSHrjn3KA0a9xb2+MrqCTXVxaYr5po=";
   };
 
   vendorHash = "sha256-7QW8BQ+5Vj6eGECLxbaiZ2CEgHYIbi55g+Rzmf/txcw=";
