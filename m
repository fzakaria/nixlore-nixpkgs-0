From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.akamai-token-validate: 0-unstable-2026-06-26 -> 1.1
Date: Mon, 03 Aug 2026 01:08:33 +0000
Message-ID: <548632.patch.d002e2715dd2@nixpkgs.nixlore.dev>
In-Reply-To: <548632@nixpkgs.nixlore.dev>
References: <548632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548632/commits/d002e2715dd2e4d17f3ac0c54fd1a572f3199c7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../http/nginx/modules/akamai-token-validate/package.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules/akamai-token-validate/package.nix b/pkgs/servers/http/nginx/modules/akamai-token-validate/package.nix
index 68e250681e19..8bf8fc31dc6d 100644
--- a/pkgs/servers/http/nginx/modules/akamai-token-validate/package.nix
+++ b/pkgs/servers/http/nginx/modules/akamai-token-validate/package.nix
@@ -7,7 +7,7 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "akamai-token-validate";
-  version = "0-unstable-2026-06-26";
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "kaltura";
