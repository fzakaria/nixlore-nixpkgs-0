From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] ci.eval.compare: sort imports in cmp-stats.py
Date: Wed, 17 Sep 2025 00:59:16 +0000
Message-ID: <443620.patch.6900cf62eebe@nixpkgs.nixlore.dev>
In-Reply-To: <443620@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620/commits/6900cf62eebec068077a12493adbdcc06f43aa87
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/cmp-stats.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
index 55e4d8ac98d9..73e852d82e5e 100644
--- a/ci/eval/compare/cmp-stats.py
+++ b/ci/eval/compare/cmp-stats.py
@@ -1,9 +1,10 @@
 import json
+import numpy as np
 import os
-from scipy.stats import ttest_rel
 import pandas as pd
-import numpy as np
+
 from pathlib import Path
+from scipy.stats import ttest_rel
 
 # Define metrics of interest (can be expanded as needed)
 METRIC_PREFIXES = ("nr", "gc")
