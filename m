From: =?utf-8?q?Estev=C3=A3o?= <estevao.biondi@mzgroup.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodejs_24: 24.21.0 -> 24.22.1
Date: Mon, 26 Oct 2026 13:53:24 +0000
Message-ID: <579225.patch.0266106881bd@nixpkgs.nixlore.dev>
In-Reply-To: <579225@nixpkgs.nixlore.dev>
References: <579225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579225/commits/0266106881bdce3bc028aa6e80c9608edd63fa88
X-GitHub-Login: tevass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the October security release, matching the version already
merged into upstream staging. Verify the source archive checksum against
the signed release manifest using the keyring pinned by update.nix.

https://nodejs.org/en/blog/release/v24.22.1
https://nodejs.org/en/blog/vulnerability/october-2026-security-releases
https://github.com/NixOS/nixpkgs/pull/576777

Assisted-by: Codex (GPT-6)
---
 pkgs/development/web/nodejs/v24.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 5fee25ab2f17..95f3a192e357 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -29,8 +29,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "24.21.0";
-  sha256 = "a6f54defb6fd7c84f41dba13d61e78e9b4e0961712cf61f29715c05f5ced94fc";
+  version = "24.22.1";
+  sha256 = "4f5379796280cdaeb0c2f358fd04b6a16cc4fb7dfa83b5a8c91a9d963b435231";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
