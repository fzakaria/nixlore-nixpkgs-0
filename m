From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] teams/forgejo: init
Date: Mon, 15 Dec 2025 19:14:30 +0000
Message-ID: <471108.patch.072391edc176@nixpkgs.nixlore.dev>
In-Reply-To: <471108@nixpkgs.nixlore.dev>
References: <471108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471108/commits/072391edc176d6a37a41f2999bb41ebc70fac000
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cce959161fb43d736d137e2218a974a418be9fc0)
---
 maintainers/team-list.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 2b5bc5a6793d..290bf07f5dd3 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -361,6 +361,20 @@ with lib.maintainers;
     shortName = "Flying Circus employees";
   };
 
+  forgejo = {
+    members = [
+      adamcstephens
+      bendlas
+      christoph-heiss
+      emilylange
+      marie
+      pyrox0
+      tebriel
+    ];
+    scope = "Maintain the Forgejo code forge, packages and modules.";
+    shortName = "Forgejo";
+  };
+
   formatter = {
     github = "nix-formatting";
   };
