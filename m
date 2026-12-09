From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] CONTRIBUTING: disallow LLMs for translations of prose
Date: Wed, 09 Dec 2026 18:16:47 +0000
Message-ID: <599954.patch.4fb270e619ae@nixpkgs.nixlore.dev>
In-Reply-To: <599954@nixpkgs.nixlore.dev>
References: <599954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954/commits/4fb270e619ae162a6d3352368cc8e3c61e8bd616
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using an LLM for translation can happen on both ends, it doesn't need to
happen on the producer side. Doing this on the producer side forces LLM
content onto those who don't like to consume it. Doing it on the
consumer side, everybody can make their own decision.

Instead of allowing machine translation we should encourage people to
write imperfect or even broken English. Basic understanding of the
language is a requirement for Nixpkgs development that we can't discuss
away, no matter how inclusive we'd like to be. It's about as elementary
as basic knowledge of the Nix language - and we're not going to tell
people "just write this in TypeScript and have your LLM translate it"
either. Without understanding basic English, there is no chance of
understanding the codebase.

Also this removes a perceived asymmetry for those writing English in the
first place, who are not allowed to use LLMs for corrections right now.
This actually has the bad incentive for those who are not mastering the
language, yet, to instead write in their own and then translate it,
rather than trying to write in English directly. Nobody benefits from
that.
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index dac6bd82b943..c705bf78ea95 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -969,7 +969,7 @@ The following situations are fully or partially exempt:
 * Use of AI tools for research, testing, debugging, or private review (for feedback on code or prose writing) is out of scope, if no substantial amount of their output is included in the resulting contribution.
   However, if these tools had a significant technical influence on your contribution, you are still responsible for it per the Accountability section, and are expected to disclose this where relevant.
 
-* Use of machine translation is exempt from the requirement to understand the translated output, and from the ban in the ["Use of LLM output in prose" section above](#use-of-llm-output-in-prose).
+* Use of machine translation is exempt from the requirement to understand the translated output.
   However, the requirements of appropriate confidence in the original text, responsibility, and disclosure still apply, and you are encouraged to additionally include the original untranslated contribution.
 
 * Use of automation in a contribution clearly marked as not being ready for merge (e.g. a draft pull request) is exempt from the requirement for full self‐review, as long as some amount of review has been done and it is expected that the requirements will be met by the time it is marked as ready.
