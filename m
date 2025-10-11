From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/90] nixos/opencloud: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:45 +0000
Message-ID: <450933.patch.a2ce44dec26a@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/a2ce44dec26aad952f9c9d75548daf4186c52b46
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/opencloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
index 21b3a139ea6a..0a59df57ca75 100644
--- a/nixos/modules/services/web-apps/opencloud.nix
+++ b/nixos/modules/services/web-apps/opencloud.nix
@@ -65,7 +65,7 @@ in
 
       stateDir = lib.mkOption {
         default = "/var/lib/opencloud";
-        type = types.str;
+        type = types.path;
         description = "OpenCloud data directory.";
       };
 
