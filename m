From: "Yernar Tursynali" <dev@zxc.sx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/xray: update configuration documentation links
Date: Sat, 31 Oct 2026 09:13:06 +0000
Message-ID: <581315.patch.2d3948f45715@nixpkgs.nixlore.dev>
In-Reply-To: <581315@nixpkgs.nixlore.dev>
References: <581315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581315/commits/2d3948f457159d37e715781adbb9db90087ca022
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 840e99e59eb4..a0e37805a581 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -37,7 +37,7 @@ with lib;
 
           Either `settingsFile` or `settings` must be specified.
 
-          See <https://www.v2fly.org/en_US/config/overview.html>.
+          See <https://xtls.github.io/en/config/>.
         '';
       };
 
@@ -63,7 +63,7 @@ with lib;
 
           Either `settingsFile` or `settings` must be specified.
 
-          See <https://www.v2fly.org/en_US/config/overview.html>.
+          See <https://xtls.github.io/en/config/>.
         '';
       };
     };
