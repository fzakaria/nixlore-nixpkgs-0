From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove aherrmann
Date: Sun, 21 Jun 2026 14:46:36 +0000
Message-ID: <533940.patch.70507edaaf97@nixpkgs.nixlore.dev>
In-Reply-To: <533940@nixpkgs.nixlore.dev>
References: <533940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533940/commits/70507edaaf97c6dd911aadba439b868b644bb7f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0fc7aee9c682906ef9f65fcab806233def3c0c7)
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bd983aa4d5e4..a30acd7b9795 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -832,12 +832,6 @@
     githubId = 207841739;
     name = "Savchenko Dmitriy";
   };
-  aherrmann = {
-    email = "andreash87@gmx.ch";
-    github = "aherrmann";
-    githubId = 732652;
-    name = "Andreas Herrmann";
-  };
   ahirner = {
     email = "a.hirner+nixpkgs@gmail.com";
     github = "ahirner";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 8d56004bad70..87d0899a2fb4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -71,7 +71,6 @@ with lib.maintainers;
       cbley
       olebedev
       groodt
-      aherrmann
       boltzmannrain
     ];
     scope = "Bazel build tool & related tools https://bazel.build/";
