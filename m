From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_22: 22.23.4 -> 22.23.5
Date: Wed, 11 Nov 2026 16:59:25 +0000
Message-ID: <586814.patch.9aa8b889523d@nixpkgs.nixlore.dev>
In-Reply-To: <586814@nixpkgs.nixlore.dev>
References: <586814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586814/commits/9aa8b889523dbfd7bd8b0387fd3bbfb76134306d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc368858ca7a000e1b3f014d94df9f0ea3b62391)
---
 pkgs/development/web/nodejs/v22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index e68a58762f62..8ae23611b7d3 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "22.23.4";
-  sha256 = "7b9adc82d612d0a2a863d96c46de2292552e250cee51956ebbe0146c42aacae9";
+  version = "22.23.5";
+  sha256 = "6cce7c58bf058700c643944903d60a325e8c9ceede1f5c2c088b435f2ada091a";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
