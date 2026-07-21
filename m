From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/lint-commits: add more conventional commit prefixes
Date: Tue, 21 Jul 2026 01:18:15 +0000
Message-ID: <544032.patch.1c28135859ae@nixpkgs.nixlore.dev>
In-Reply-To: <544032@nixpkgs.nixlore.dev>
References: <544032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544032/commits/1c28135859ae8769e2b1952fe661ca4429179356
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #543681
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
