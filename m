From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop chrisrosset
Date: Wed, 21 Oct 2026 20:49:03 +0000
Message-ID: <577005.patch.154956f3ff34@nixpkgs.nixlore.dev>
In-Reply-To: <577005@nixpkgs.nixlore.dev>
References: <577005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577005/commits/154956f3ff34cbcb25a492e5121fab8198190837
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2017, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix                   | 6 ------
 pkgs/development/python-modules/ephem/default.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..f998fa7be5c1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5349,12 +5349,6 @@
     githubId = 271099;
     name = "Chris Williams";
   };
-  chrisrosset = {
-    email = "chris@rosset.org.uk";
-    github = "chrisrosset";
-    githubId = 1103294;
-    name = "Christopher Rosset";
-  };
   christo-auer = {
     name = "Christopher Auer";
     github = "christo-auer";
diff --git a/pkgs/development/python-modules/ephem/default.nix b/pkgs/development/python-modules/ephem/default.nix
index 84f0cbda77f9..b95f0381f40c 100644
--- a/pkgs/development/python-modules/ephem/default.nix
+++ b/pkgs/development/python-modules/ephem/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     description = "Compute positions of the planets and stars";
     homepage = "https://github.com/brandon-rhodes/pyephem";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ chrisrosset ];
+    maintainers = [ ];
   };
 }
