From: "eveeifyeve" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: Add documentation to not nitpick if it's bunch/excessive/could be done in another issue/pr for new contributors.
Date: Sat, 28 Feb 2026 07:01:58 +0000
Message-ID: <495114.patch.65eb84669f5d@nixpkgs.nixlore.dev>
In-Reply-To: <495114@nixpkgs.nixlore.dev>
References: <495114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495114/commits/65eb84669f5dca5289431ced7181c984ce4a535a
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #492829
---
 CONTRIBUTING.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 9d2b42e194d2..8ba097ab2088 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -304,6 +304,8 @@ If you find anything related that could be improved but is not immediately requi
 - Tracking your idea in an issue,
 - Offering to review a follow-up pull request,
 - Making concrete [suggestions](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/incorporating-feedback-in-your-pull-request) in the same pull request.
+- Especially to new contributors with a very minimal contribution count, consider if the suggestion could be in a followup pr/issue.
+- If it's Excessive/bunch of nitpicks for new contributors, as it causes more harm and complex issues (if they apply your nitpicks) that they can't solve like `error: expected a set but found a function: «lambda @ «string»:1:23»` therefore could be done in another issue/pr.
 
 For example, follow-up changes could involve refactoring code in the affected files.
 
