From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] workflows/pull-request-target: remove leftover secret
Date: Thu, 06 Nov 2025 11:36:41 +0000
Message-ID: <459117.patch.70a669388610@nixpkgs.nixlore.dev>
In-Reply-To: <459117@nixpkgs.nixlore.dev>
References: <459117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459117/commits/70a6693886107028e11b544752edf73f4f903ce2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was used for reviewers.yml, which has been removed.

(cherry picked from commit c58139723adf1499014faf5ceb4e65ac236ee07c)
---
 .github/workflows/pull-request-target.yml | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/.github/workflows/pull-request-target.yml b/.github/workflows/pull-request-target.yml
index a3774366bc9b..f74ce93de354 100644
--- a/.github/workflows/pull-request-target.yml
+++ b/.github/workflows/pull-request-target.yml
@@ -12,9 +12,6 @@ on:
         required: true
       NIXPKGS_CI_APP_PRIVATE_KEY:
         required: true
-      OWNER_APP_PRIVATE_KEY:
-        # The Test workflow should not actually request reviews from owners.
-        required: false
 
 concurrency:
   group: pr-${{ github.workflow }}-${{ github.event_name }}-${{ github.event.pull_request.number || github.run_id }}
