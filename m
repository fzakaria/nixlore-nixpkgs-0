From: "Franek" <me@sador.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] chore: remove dead code
Date: Sun, 05 Oct 2025 13:49:10 +0000
Message-ID: <448855.patch.3e5de98fc82f@nixpkgs.nixlore.dev>
In-Reply-To: <448855@nixpkgs.nixlore.dev>
References: <448855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448855/commits/3e5de98fc82f319cccba2371f3647ea89e6cf98e
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 83f41602a670..126dd1fab506 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -7,7 +7,6 @@
 }:
 let
   cfg = config.services.invidious;
-  isNew = lib.versionAtLeast config.system.stateVersion "25.11";
 
   inherit (lib) types;
 
