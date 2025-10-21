From: "Franek" <me@sador.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] chore: reformat file properly
Date: Tue, 21 Oct 2025 15:21:29 +0000
Message-ID: <454234.patch.06a0338fbc80@nixpkgs.nixlore.dev>
In-Reply-To: <454234@nixpkgs.nixlore.dev>
References: <454234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454234/commits/06a0338fbc80e76fdf8a778a5b008cfc2c655ef9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3fd6717c2207fd9cae2049c634432e3bbaf1e06c)
---
 nixos/modules/services/web-apps/invidious.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 1256903d644c..1857e32741f5 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -27,7 +27,7 @@ let
             nativeBuildInputs = [ pkgs.yq-go ];
           }
           ''
-          ${pkgs.yq-go}/bin/yq -o=yaml < ${lib.escapeShellArg file} > $out
+            ${pkgs.yq-go}/bin/yq -o=yaml < ${lib.escapeShellArg file} > $out
           ''
     );
 
