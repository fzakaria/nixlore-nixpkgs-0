From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] licenses.bsd3ClauseTso: rename and add spdxId
Date: Thu, 21 Aug 2025 03:26:09 +0000
Message-ID: <435469.patch.dd9fa15dbf87@nixpkgs.nixlore.dev>
In-Reply-To: <435469@nixpkgs.nixlore.dev>
References: <435469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435469/commits/dd9fa15dbf873030f182699c2a34f6d27729fab1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it got accepted and merged to spdx: https://github.com/spdx/license-list-XML/pull/2815
---
 lib/licenses.nix                      | 12 +++---------
 pkgs/by-name/xo/xorg-docs/package.nix |  2 +-
 2 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 7204e5e539c6..67a2b4c2f040 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -232,15 +232,9 @@ lib.mapAttrs mkLicense (
       fullName = "Lawrence Berkeley National Labs BSD variant license";
     };
 
-    bsd3TheodoreTso = {
-      fullName = "BSD 3 Clause Theodore Tso Variant";
-      # TODO: if the license gets accepted to spdx then
-      #   add spdxId
-      # else
-      #   remove license
-      #   && replace all references with bsd3
-      # https://tools.spdx.org/app/license_requests/442/
-      # https://github.com/spdx/license-list-XML/issues/2702
+    bsd3ClauseTso = {
+      spdxId = "BSD-3-Clause-Tso";
+      fullName = "BSD 3-Clause Tso variant";
     };
 
     bsdAxisNoDisclaimerUnmodified = {
diff --git a/pkgs/by-name/xo/xorg-docs/package.nix b/pkgs/by-name/xo/xorg-docs/package.nix
index 8858cb6857cf..2d81c08103a5 100644
--- a/pkgs/by-name/xo/xorg-docs/package.nix
+++ b/pkgs/by-name/xo/xorg-docs/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       hpnd
       bsd3
       bsdOriginalUC
-      bsd3TheodoreTso
+      bsd3ClauseTso
       bsd2
       isc
       sgi-b-20
