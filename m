From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] teams/forgejo: init
Date: Wed, 05 Nov 2025 18:00:10 +0000
Message-ID: <458892.patch.cce959161fb4@nixpkgs.nixlore.dev>
In-Reply-To: <458892@nixpkgs.nixlore.dev>
References: <458892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458892/commits/cce959161fb43d736d137e2218a974a418be9fc0
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d7bd0f8d3e0b..260e5b576851 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -363,6 +363,20 @@ with lib.maintainers;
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
