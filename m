From: "zapashcanon" <leo@ndrs.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] team/ocaml: add redianthus
Date: Tue, 28 Oct 2025 10:35:03 +0000
Message-ID: <456422.patch.6c86bef326f4@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422/commits/6c86bef326f40f0d68d6de64e727d99e9815a5e3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 470d48fc2db23e93cd5161bb5758b318a99fdd7a)
---
 maintainers/team-list.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index efde28d4ae37..5269c8b28e73 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -963,7 +963,10 @@ with lib.maintainers;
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
