From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: replace "unmaintained" label with "no default reviewers"
Date: Sat, 26 Sep 2026 22:24:02 +0000
Message-ID: <567259.patch.aea1a1a7aeae@nixpkgs.nixlore.dev>
In-Reply-To: <567259@nixpkgs.nixlore.dev>
References: <567259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567259/commits/aea1a1a7aeae6175297f4b4c51d769e18ffd6068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a6dae13945b70a25f9dfeed7f7c4e74b1dc36cb)
---
 ci/github-script/bot.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index efb5f4935aa8..aa607d0dfc1b 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -491,7 +491,7 @@ export default async ({ github, context, core, dry }) => {
           ),
         ).map((id) => parseInt(id))
 
-        prLabels['7.unmaintained'] =
+        prLabels['7.no default reviewers'] =
           user_maintainers.length === 0 &&
           team_maintainers.length === 0 &&
           owners.length === 0
