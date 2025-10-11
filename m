From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/90] nixos/nzbhydra2: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:25 +0000
Message-ID: <450933.patch.465de571dad4@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/465de571dad4c4548e8b9437ea6fdd76dfa4559c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nzbhydra2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbhydra2.nix b/nixos/modules/services/misc/nzbhydra2.nix
index 5636f1a422a1..eab48ff8ec6b 100644
--- a/nixos/modules/services/misc/nzbhydra2.nix
+++ b/nixos/modules/services/misc/nzbhydra2.nix
@@ -14,7 +14,7 @@ in
       enable = lib.mkEnableOption "NZBHydra2, Usenet meta search";
 
       dataDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/nzbhydra2";
         description = "The directory where NZBHydra2 stores its data files.";
       };
