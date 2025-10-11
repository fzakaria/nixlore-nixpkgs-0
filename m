From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 84/90] nixos/kavita: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:47 +0000
Message-ID: <450933.patch.8d51cd6f075c@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/8d51cd6f075ce9e6bed03029dfc4983088f33831
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kavita.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index bd42fb0885b3..bb98457abb24 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -41,7 +41,7 @@ in
 
     dataDir = lib.mkOption {
       default = "/var/lib/kavita";
-      type = lib.types.str;
+      type = lib.types.path;
       description = "The directory where Kavita stores its state.";
     };
 
