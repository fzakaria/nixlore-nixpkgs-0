From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@telecom-paris.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] misc: update labeler following Coq -> Rocq renaming
Date: Tue, 14 Jul 2026 13:28:47 +0000
Message-ID: <541797.patch.e49e695680e7@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797/commits/e49e695680e72b04979d576bc0329188989927c0
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 524bfea1a1b3..51a10a54daac 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -43,14 +43,6 @@
               - .github/**/*
               - ci/**/*.*
 
-"6.topic: coq":
-  - any:
-      - changed-files:
-          - any-glob-to-any-file:
-              - pkgs/applications/science/logic/coq/**/*
-              - pkgs/development/coq-modules/**/*
-              - pkgs/top-level/coq-packages.nix
-
 "6.topic: COSMIC":
   - any:
       - changed-files:
@@ -466,6 +458,18 @@
           - any-glob-to-any-file:
               - pkgs/development/rocm-modules/**/*
 
+"6.topic: rocq":
+  - any:
+      - changed-files:
+          - any-glob-to-any-file:
+              - pkgs/applications/science/logic/coq/**/*
+              - pkgs/applications/science/logic/rocq-core/**/*
+              - pkgs/build-support/coq/**/*
+              - pkgs/build-support/rocq/**/*
+              - pkgs/development/rocq-modules/**/*
+              - pkgs/top-level/coq-packages.nix
+              - pkgs/top-level/rocq-packages.nix
+
 "6.topic: ruby":
   - any:
       - changed-files:
