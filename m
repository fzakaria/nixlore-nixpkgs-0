From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: disallow LLM output in issues
Date: Wed, 09 Dec 2026 18:00:21 +0000
Message-ID: <599952.patch.710486257bac@nixpkgs.nixlore.dev>
In-Reply-To: <599952@nixpkgs.nixlore.dev>
References: <599952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599952/commits/710486257bac2a5bc1913b4377f6c60c314a32d2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the same arguments that make us forbid LLM output in PRs also apply
to issues.
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index dac6bd82b943..5fde15a80134 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -945,7 +945,7 @@ Automation without any manual review must not be used as the sole arbiter of whe
 ## Use of LLM output in prose
 [use-of-llm-output-in-prose]: #use-of-llm-output-in-prose
 
-In general, and subject to the exemptions below, prose in pull request descriptions, comments, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output.
+In general, and subject to the exemptions below, prose in comments, issues, pull request descriptions, and reviews, as well as in commit message bodies (after the first line), must not contain LLM output.
 Manually selected quotes of relevant code, discussion, or documentation (e.g. from an upstream) are exempt from this.
 
 ## Transparency
