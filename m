From: "Robbert Gurdeep Singh" <Robbert.GurdeepSingh@imec.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud34.packages.apps.recognize: bump nodejs to 26
Date: Tue, 17 Nov 2026 16:36:21 +0000
Message-ID: <589576.patch.3a519266ee84@nixpkgs.nixlore.dev>
In-Reply-To: <589576@nixpkgs.nixlore.dev>
References: <589576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589576/commits/3a519266ee849bb46be0c68e575c38bee6569f7f
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: #581880
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 7d3e7b0094dd..4306d19200ba 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -2,7 +2,7 @@
   stdenv,
   fetchurl,
   lib,
-  nodejs_22,
+  nodejs_26,
   node-pre-gyp,
   node-gyp,
   python3,
@@ -15,7 +15,7 @@
   ncVersion,
 }:
 let
-  nodejs = nodejs_22;
+  nodejs = nodejs_26;
   latestVersionForNc = {
     "32" = {
       version = "10.0.7";
