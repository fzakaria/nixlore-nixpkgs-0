From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.2.0 -> 26.3.0
Date: Mon, 01 Jun 2026 13:39:40 +0000
Message-ID: <526725.patch.2b0034c68ec5@nixpkgs.nixlore.dev>
In-Reply-To: <526725@nixpkgs.nixlore.dev>
References: <526725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526725/commits/2b0034c68ec5b973b9989f383e7f6ac5382c1194
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8156552b3a8ad1f21b9d61ccb838ed355aeec830)
---
 pkgs/development/web/nodejs/v26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index 7abb9b12f71f..930d8a474aa4 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.2.0";
-  sha256 = "ea82be7db418f54b3ef153a02d44d4f6748466f4765ae80bc484f34af40df610";
+  version = "26.3.0";
+  sha256 = "319ad5d7d20cc622e55eb75b9f1a2546b77a08bd462b67030d0c89316c2c2349";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
