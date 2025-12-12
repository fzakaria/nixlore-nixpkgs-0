From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-piper: fix typo in zeroconf option
Date: Fri, 12 Dec 2025 11:05:51 +0000
Message-ID: <470121.patch.5b958cffb0ba@nixpkgs.nixlore.dev>
In-Reply-To: <470121@nixpkgs.nixlore.dev>
References: <470121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470121/commits/5b958cffb0baacfcd27afa841727dd76d4f7b778
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/wyoming/piper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index 6c7441399ecd..247377eaeb31 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -178,7 +178,7 @@ in
                 "--noise-w-scale"
                 options.noiseWidth
               ]
-              ++ lib.optionals options.zerconf.enable [
+              ++ lib.optionals options.zeroconf.enable [
                 "--zeroconf"
                 options.zeroconf.name
               ]
