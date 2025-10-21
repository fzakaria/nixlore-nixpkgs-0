From: "Franek" <me@sador.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] chore: remove dead code
Date: Tue, 21 Oct 2025 15:21:31 +0000
Message-ID: <454234.patch.21f0df1dabae@nixpkgs.nixlore.dev>
In-Reply-To: <454234@nixpkgs.nixlore.dev>
References: <454234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454234/commits/21f0df1dabaedb03556b2e6c04b1e22c71d59a16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e5de98fc82f319cccba2371f3647ea89e6cf98e)
---
 nixos/modules/services/web-apps/invidious.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index d0f4503c1358..4ec772c82346 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -7,7 +7,6 @@
 }:
 let
   cfg = config.services.invidious;
-  isNew = lib.versionAtLeast config.system.stateVersion "25.11";
 
   inherit (lib) types;
 
