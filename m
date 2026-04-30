From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mopidy: fix test
Date: Thu, 30 Apr 2026 20:42:26 +0000
Message-ID: <515175.patch.2c95ca9c029a@nixpkgs.nixlore.dev>
In-Reply-To: <515175@nixpkgs.nixlore.dev>
References: <515175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515175/commits/2c95ca9c029a558f7c6bdcaafdc71f168aef9025
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 544b107998f773945088d947df852bd7db9aa27d)
---
 nixos/modules/services/audio/mopidy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
index 1ec1950a0970..05ab6e8bce87 100644
--- a/nixos/modules/services/audio/mopidy.nix
+++ b/nixos/modules/services/audio/mopidy.nix
@@ -55,6 +55,7 @@ in
 
       settings = lib.mkOption {
         inherit (settingsFormat) type;
+        default = { };
         example.mpd = {
           enabled = true;
           hostname = "::";
