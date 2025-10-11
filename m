From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/90] nixos/scanservjs: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:15:27 +0000
Message-ID: <450933.patch.6f3b48c47394@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/6f3b48c47394f906048fae4c9c2300bbf83a0dac
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/scanservjs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/scanservjs.nix b/nixos/modules/services/hardware/scanservjs.nix
index 774bff45744b..e3280d4e1e7c 100644
--- a/nixos/modules/services/hardware/scanservjs.nix
+++ b/nixos/modules/services/hardware/scanservjs.nix
@@ -58,7 +58,7 @@ in
   options.services.scanservjs = {
     enable = lib.mkEnableOption "scanservjs";
     stateDir = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/lib/scanservjs";
       description = ''
         State directory for scanservjs.
