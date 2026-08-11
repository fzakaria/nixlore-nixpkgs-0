From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ci/github-script/.gitignore: add comparison artifact
Date: Tue, 11 Aug 2026 00:45:11 +0000
Message-ID: <551319.patch.ca4cf44ba58c@nixpkgs.nixlore.dev>
In-Reply-To: <551319@nixpkgs.nixlore.dev>
References: <551319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551319/commits/ca4cf44ba58ce73a8e606e757acd05a1cf58694c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed by check-target-branch.

(cherry picked from commit 78df5b944fe7930dd6fee5d247b5811748050eda)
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
