From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler-no-sync: add release-25.11 for CI stuff
Date: Tue, 25 Nov 2025 10:24:36 +0000
Message-ID: <464873.patch.fb0fb7420fca@nixpkgs.nixlore.dev>
In-Reply-To: <464873@nixpkgs.nixlore.dev>
References: <464873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464873/commits/fb0fb7420fcafaaced083c6767da35617f2837f3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler-no-sync.yml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 99d1b85c3c7b..bf06521c52f7 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -31,4 +31,13 @@
               - ci/**/*.*
               - maintainers/github-teams.json
 
+"backport release-25.11":
+  - any:
+      - changed-files:
+          - any-glob-to-any-file:
+              - .github/actions/*
+              - .github/workflows/*
+              - ci/**/*.*
+              - maintainers/github-teams.json
+
 # keep-sorted end
