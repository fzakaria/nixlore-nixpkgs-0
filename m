From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/labeler-no-sync: add release-26.11 for CI stuff
Date: Tue, 24 Nov 2026 20:07:52 +0000
Message-ID: <592692.patch.f1fa63aaad74@nixpkgs.nixlore.dev>
In-Reply-To: <592692@nixpkgs.nixlore.dev>
References: <592692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592692/commits/f1fa63aaad74dc380b8db4377217ee514beb98a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 51c7f209de067b0edb67a6c1a7d18a74dc7f9cf7)
---
 .github/labeler-no-sync.yml | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
index 88a2b267484a..90441bc8e594 100644
--- a/.github/labeler-no-sync.yml
+++ b/.github/labeler-no-sync.yml
@@ -33,4 +33,15 @@
               - maintainers/github-teams.json
       - base-branch: ['master']
 
+"backport release-26.11":
+  - all:
+      - changed-files:
+          - any-glob-to-any-file:
+              - .github/actions/**/*
+              - .github/workflows/*
+              - .github/labeler*.yml
+              - ci/**/*.*
+              - maintainers/github-teams.json
+      - base-branch: ['master']
+
 # keep-sorted end
