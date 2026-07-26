From: "tristanqtn" <tristan.querton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add tristanqtn
Date: Sun, 26 Jul 2026 12:32:48 +0000
Message-ID: <545934.patch.d172dbadcf26@nixpkgs.nixlore.dev>
In-Reply-To: <545934@nixpkgs.nixlore.dev>
References: <545934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545934/commits/d172dbadcf26ea9722b7283840fa1e376601767b
X-GitHub-Login: tristanqtn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding myself as a co-maintainer of exegol.
---
 maintainers/maintainer-list.nix    | 6 ++++++
 pkgs/by-name/ex/exegol/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ed1f2c3b5540..4b68cb2b2857 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29321,6 +29321,12 @@
     githubId = 5356506;
     name = "Tricia Tan";
   };
+  tristanqtn = {
+    email = "tristan.querton@gmail.com";
+    github = "tristanqtn";
+    githubId = 77152870;
+    name = "Tristan Querton";
+  };
   trobert = {
     email = "thibaut.robert@gmail.com";
     github = "trobert";
diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index d3ac55b8d445..30501d444401 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -79,6 +79,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       _0b11stan
       charB66
       macbucheron
+      tristanqtn
     ];
   };
 })
