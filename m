From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/lint-commits: add more conventional commit prefixes
Date: Wed, 22 Jul 2026 13:28:16 +0000
Message-ID: <544556.patch.c066daa162bb@nixpkgs.nixlore.dev>
In-Reply-To: <544556@nixpkgs.nixlore.dev>
References: <544556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544556/commits/c066daa162bb9a58b9bbb816c2bed90217a13ce3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #543681

(cherry picked from commit 1c28135859ae8769e2b1952fe661ca4429179356)
---
 ci/github-script/lint-commits.js | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
index 0828db23a2bc..51c81332490d 100644
--- a/ci/github-script/lint-commits.js
+++ b/ci/github-script/lint-commits.js
@@ -74,8 +74,10 @@ async function checkCommitMessages({ commits, core }) {
     'fix',
     'perf',
     'refactor',
+    'services',
     'style',
     'test',
+    'update',
   ]
 
   /**
