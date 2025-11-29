From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/commits: clarify commit hash not found message
Date: Sat, 29 Nov 2025 10:46:43 +0000
Message-ID: <466218.patch.7352220d2175@nixpkgs.nixlore.dev>
In-Reply-To: <466218@nixpkgs.nixlore.dev>
References: <466218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466218/commits/7352220d217567f5e6a7b58e681eaaf15b8b1f39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per matrix.

(cherry picked from commit 3b4575c8c969a2c81783b6ba1bb6c0aa27926d9e)
---
 ci/github-script/commits.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 241bc95ee1b5..91cfe00fa58c 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -46,7 +46,7 @@ module.exports = async ({ github, context, core, dry, cherryPicks }) => {
           sha,
           commit,
           severity: 'warning',
-          message: `Couldn't locate original commit hash in message of ${sha}.`,
+          message: `Couldn't locate the cherry-picked commit's hash in the commit message of ${sha}.`,
           type: 'no-commit-hash',
         }
 
