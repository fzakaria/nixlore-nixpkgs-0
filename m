From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] ci.eval.compare: delete unreferenced global
Date: Thu, 18 Sep 2025 13:40:42 +0000
Message-ID: <444030.patch.c9156ea2633b@nixpkgs.nixlore.dev>
In-Reply-To: <444030@nixpkgs.nixlore.dev>
References: <444030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444030/commits/c9156ea2633ba427ee427e085572435563d44cf3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9959a4e507f8a69fda50e631715fd7ae00adf9f9)
---
 ci/eval/compare/cmp-stats.py | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 82127d0ac809..14bd4e029dea 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -8,9 +8,6 @@ from pathlib import Path
 from scipy.stats import ttest_rel
 from tabulate import tabulate
 
-# Define metrics of interest (can be expanded as needed)
-METRIC_PREFIXES = ("nr", "gc")
-
 
 def flatten_data(json_data: dict) -> dict:
     """
