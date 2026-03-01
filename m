From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] fix: typo Enqueing -> Enqueuing in merge.js
Date: Sun, 01 Mar 2026 13:35:13 +0000
Message-ID: <495519.patch.d338b02a71f4@nixpkgs.nixlore.dev>
In-Reply-To: <495519@nixpkgs.nixlore.dev>
References: <495519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495519/commits/d338b02a71f4b39e1612fa78861fef1c6163bcde
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a91c688bc424987e2a4a7899e54dd7ef8f90701)
---
 ci/github-script/merge.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index d4b5e4a0b826..c229713b47c0 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -195,7 +195,7 @@ async function handleMerge({
         `:heavy_check_mark: [Queued](${resp.enqueuePullRequest.mergeQueueEntry.mergeQueue.url}) for merge (#306934)`,
       ]
     } catch (e) {
-      log('Enqueing failed', e.response.errors[0].message)
+      log('Enqueuing failed', e.response.errors[0].message)
     }
 
     // If required status checks are not satisfied, yet, the above will fail. In this case
