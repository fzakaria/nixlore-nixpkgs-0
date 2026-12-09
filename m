From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_22: 22.23.0 -> 22.24.0
Date: Wed, 09 Dec 2026 09:34:54 +0000
Message-ID: <599767.patch.42987e8c7cd4@nixpkgs.nixlore.dev>
In-Reply-To: <599767@nixpkgs.nixlore.dev>
References: <599767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599767/commits/42987e8c7cd4b4c5fd1124528f8af8497a3cb931
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 63d3596276d520232244bf81f4e31725d5d6c87f)
---
 pkgs/development/web/nodejs/v22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 99bcfc909258..53c4493e359a 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "22.23.5";
-  sha256 = "6cce7c58bf058700c643944903d60a325e8c9ceede1f5c2c088b435f2ada091a";
+  version = "22.24.0";
+  sha256 = "96126a642227a60dc2c2b30d8ded771141da9e126903618e6ce2a6ac6d452102";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
