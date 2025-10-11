From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/90] nixos/readarr: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:52 +0000
Message-ID: <450933.patch.9e14860befc6@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/9e14860befc6f1070b84b1942a744d2702f6cd86
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/servarr/readarr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/servarr/readarr.nix b/nixos/modules/services/misc/servarr/readarr.nix
index 3933ec0305f4..c8cffe8038d8 100644
--- a/nixos/modules/services/misc/servarr/readarr.nix
+++ b/nixos/modules/services/misc/servarr/readarr.nix
@@ -14,7 +14,7 @@ in
       enable = lib.mkEnableOption "Readarr, a Usenet/BitTorrent ebook downloader";
 
       dataDir = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/readarr/";
         description = "The directory where Readarr stores its data files.";
       };
