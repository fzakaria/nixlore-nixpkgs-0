From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ci/github-script/.gitignore: add comparison artifact
Date: Sat, 08 Aug 2026 14:32:20 +0000
Message-ID: <550500.patch.78df5b944fe7@nixpkgs.nixlore.dev>
In-Reply-To: <550500@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500/commits/78df5b944fe7930dd6fee5d247b5811748050eda
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed by check-target-branch.
---
 ci/github-script/.gitignore | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/github-script/.gitignore b/ci/github-script/.gitignore
index 6b8a37657bc7..33a8fb974c64 100644
--- a/ci/github-script/.gitignore
+++ b/ci/github-script/.gitignore
@@ -1,2 +1,4 @@
+comparison
+comparison.zip
 node_modules
 step-summary.md
