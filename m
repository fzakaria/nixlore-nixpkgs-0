From: "zapashcanon" <leo@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team/ocaml: add redianthus
Date: Tue, 07 Oct 2025 22:07:33 +0000
Message-ID: <449676.patch.470d48fc2db2@nixpkgs.nixlore.dev>
In-Reply-To: <449676@nixpkgs.nixlore.dev>
References: <449676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449676/commits/470d48fc2db23e93cd5161bb5758b318a99fdd7a
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index cb0c001ccd8b..5ef3b72ab671 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -982,7 +982,10 @@ with lib.maintainers;
   };
 
   ocaml = {
-    members = [ alizter ];
+    members = [
+      alizter
+      redianthus
+    ];
     github = "ocaml";
     scope = "Maintain the OCaml compiler and package set.";
     shortName = "OCaml";
