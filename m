From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mopidy: fix test
Date: Mon, 08 Dec 2025 11:29:14 +0000
Message-ID: <468949.patch.544b107998f7@nixpkgs.nixlore.dev>
In-Reply-To: <468949@nixpkgs.nixlore.dev>
References: <468949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468949/commits/544b107998f773945088d947df852bd7db9aa27d
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
