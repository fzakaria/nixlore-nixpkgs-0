From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/test: add ci/eval to PR tests
Date: Tue, 01 Sep 2026 11:29:30 +0000
Message-ID: <558763.patch.1e5a211fd76f@nixpkgs.nixlore.dev>
In-Reply-To: <558763@nixpkgs.nixlore.dev>
References: <558763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558763/commits/1e5a211fd76f4a7f00759fd29554a3b6a1943ffe
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/test.yml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index d8ea1194f879..c7de5a2dbf44 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -79,6 +79,16 @@ jobs:
               '.github/workflows/lint.yml',
               '.github/workflows/pull-request-target.yml',
               '.github/workflows/test.yml',
+              'ci/eval/chunk.nix',
+              'ci/eval/compare/cmp-stats.py',
+              'ci/eval/compare/default.nix',
+              'ci/eval/compare/generate-step-summary.jq',
+              'ci/eval/compare/maintainers.nix',
+              'ci/eval/compare/utils.nix',
+              'ci/eval/default.nix',
+              'ci/eval/diff.nix',
+              'ci/eval/outpaths.nix',
+              'ci/eval/pre-eval.nix',
               'ci/github-script/bot.js',
               'ci/github-script/check-target-branch.ts',
               'ci/github-script/commits.js',
