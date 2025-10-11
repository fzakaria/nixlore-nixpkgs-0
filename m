From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/90] nixos/plausible: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:43 +0000
Message-ID: <450933.patch.414453aadaa0@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/414453aadaa0254c96ba3202bc08942f65678d36
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/plausible.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
index 8e9f6aace6ab..487d383deb14 100644
--- a/nixos/modules/services/web-apps/plausible.nix
+++ b/nixos/modules/services/web-apps/plausible.nix
@@ -43,7 +43,7 @@ in
         };
         socket = mkOption {
           default = "/run/postgresql";
-          type = types.str;
+          type = types.path;
           description = ''
             Path to the UNIX domain-socket to communicate with `postgres`.
           '';
