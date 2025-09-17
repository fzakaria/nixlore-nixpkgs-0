From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] ci.eval.compare: delete unreferenced global
Date: Wed, 17 Sep 2025 00:59:25 +0000
Message-ID: <443620.patch.9959a4e507f8@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/9959a4e507f8a69fda50e631715fd7ae00adf9f9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index ea35fa87f1bc..f4f8bdfadd44 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -9,9 +9,6 @@ from pathlib import Path
 from scipy.stats import ttest_rel
 from tabulate import tabulate
 
-# Define metrics of interest (can be expanded as needed)
-METRIC_PREFIXES = ("nr", "gc")
-
 
 def flatten_data(json_data: dict) -> dict:
     """
