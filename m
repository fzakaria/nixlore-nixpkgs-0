From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/woodpecker: add marcusramberg to maintainers
Date: Sun, 12 Oct 2025 22:54:40 +0000
Message-ID: <451490.patch.5269799dae89@nixpkgs.nixlore.dev>
In-Reply-To: <451490@nixpkgs.nixlore.dev>
References: <451490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451490/commits/5269799dae898cd81cf264d8aeede13f11301b50
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/woodpecker/agents.nix    | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/woodpecker/agents.nix b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
index 2d345417e118..843ed362a7a9 100644
--- a/nixos/modules/services/continuous-integration/woodpecker/agents.nix
+++ b/nixos/modules/services/continuous-integration/woodpecker/agents.nix
@@ -110,7 +110,10 @@ let
   };
 in
 {
-  meta.maintainers = with lib.maintainers; [ ambroisie ];
+  meta.maintainers = with lib.maintainers; [
+    ambroisie
+    marcusramberg
+  ];
 
   options = {
     services.woodpecker-agents = {
