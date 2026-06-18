From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.3.0 -> 26.3.1
Date: Thu, 18 Jun 2026 05:30:11 +0000
Message-ID: <532887.patch.fa456545874a@nixpkgs.nixlore.dev>
In-Reply-To: <532887@nixpkgs.nixlore.dev>
References: <532887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532887/commits/fa456545874ac41e51d09b7f87ff9892adfb045d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ebb7487289e46118b3b630c05e61af254ce12ca2)
---
 pkgs/development/web/nodejs/v26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index 930d8a474aa4..500d00eaaef0 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.3.0";
-  sha256 = "319ad5d7d20cc622e55eb75b9f1a2546b77a08bd462b67030d0c89316c2c2349";
+  version = "26.3.1";
+  sha256 = "979b9b8308a8d2d4a27c662ed50448c85f970c0fd4f5ce8b98e8da78c441f2bc";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
