From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove ylecornec
Date: Sun, 21 Jun 2026 14:13:04 +0000
Message-ID: <533929.patch.f3db0adabec6@nixpkgs.nixlore.dev>
In-Reply-To: <533929@nixpkgs.nixlore.dev>
References: <533929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533929/commits/f3db0adabec695ca1dced0e2325648876859cbcb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57b40c9e414989e27a65d10eed1edee699a02ab2)
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ff085e25165..e475523c955f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -30418,12 +30418,6 @@
     githubId = 1742643;
     name = "Ravi Peters";
   };
-  ylecornec = {
-    email = "yves.stan.lecornec@tweag.io";
-    github = "ylecornec";
-    githubId = 5978566;
-    name = "Yves-Stan Le Cornec";
-  };
   ylh = {
     email = "nixpkgs@ylh.io";
     github = "ylh";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e20e007c8511..6df65b663051 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -73,7 +73,6 @@ with lib.maintainers;
       olebedev
       groodt
       aherrmann
-      ylecornec
       boltzmannrain
     ];
     scope = "Bazel build tool & related tools https://bazel.build/";
