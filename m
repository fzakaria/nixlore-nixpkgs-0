From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] maintainers: remove aherrmann
Date: Mon, 22 Jun 2026 07:03:08 +0000
Message-ID: <534162.patch.f0fc7aee9c68@nixpkgs.nixlore.dev>
In-Reply-To: <534162@nixpkgs.nixlore.dev>
References: <534162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534162/commits/f0fc7aee9c682906ef9f65fcab806233def3c0c7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 636b32cb7c78..d3d289df0936 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -846,12 +846,6 @@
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
index a9f5c134c9e3..1480b3733b92 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -70,7 +70,6 @@ with lib.maintainers;
     members = [
       cbley
       groodt
-      aherrmann
       boltzmannrain
     ];
     scope = "Bazel build tool & related tools https://bazel.build/";
