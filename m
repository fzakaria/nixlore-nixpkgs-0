From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] .github/labeler-no-sync: add release-25.11 for CI stuff
Date: Thu, 22 Jan 2026 04:32:02 +0000
Message-ID: <482540.patch.5e9abe039e7e@nixpkgs.nixlore.dev>
In-Reply-To: <482540@nixpkgs.nixlore.dev>
References: <482540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482540/commits/5e9abe039e7e60757bf8064c85c3ff3f06b8f4aa
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb0fb7420fcafaaced083c6767da35617f2837f3)
---
 .github/labeler-no-sync.yml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index ccce20241368..a603c3c086de 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -22,4 +22,13 @@
               - doc/**/*
               - nixos/doc/**/*
 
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
