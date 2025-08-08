From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/matrix-conduit: add SchweGELBin as maintainer
Date: Fri, 08 Aug 2025 13:27:20 +0000
Message-ID: <432008.patch.b07bdd00d2e7@nixpkgs.nixlore.dev>
In-Reply-To: <432008@nixpkgs.nixlore.dev>
References: <432008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432008/commits/b07bdd00d2e7dd0a5eb682ae31424200c66fd3d0
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/conduit.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index ea699393ede6..3e8bb1e9d396 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -11,7 +11,10 @@ let
   configFile = format.generate "conduit.toml" cfg.settings;
 in
 {
-  meta.maintainers = with lib.maintainers; [ pstn ];
+  meta.maintainers = with lib.maintainers; [
+    pstn
+    SchweGELBin
+  ];
   options.services.matrix-conduit = {
     enable = lib.mkEnableOption "matrix-conduit";
 
