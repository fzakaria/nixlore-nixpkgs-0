From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/bot: replace "unmaintained" label with "no default reviewers"
Date: Sat, 26 Sep 2026 20:54:54 +0000
Message-ID: <567241.patch.5a6dae13945b@nixpkgs.nixlore.dev>
In-Reply-To: <567241@nixpkgs.nixlore.dev>
References: <567241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567241/commits/5a6dae13945b70a25f9dfeed7f7c4e74b1dc36cb
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
