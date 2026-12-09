From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CONTRIBUTING: remove machine translation exemption from automation/AI policy
Date: Wed, 09 Dec 2026 18:16:48 +0000
Message-ID: <599954.patch.575020dfd38f@nixpkgs.nixlore.dev>
In-Reply-To: <599954@nixpkgs.nixlore.dev>
References: <599954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599954/commits/575020dfd38f9f6f1a7458b6f4d4029a259da9bc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we forbid LLM output in prose, and with the previous commit, this
clause became mostly redundant: We expect contributors to write English
prose without LLMs, so of course they should also reasonably understand
what they're writing.
---
 CONTRIBUTING.md | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index c705bf78ea95..245f32c6362f 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -969,9 +969,6 @@ The following situations are fully or partially exempt:
 * Use of AI tools for research, testing, debugging, or private review (for feedback on code or prose writing) is out of scope, if no substantial amount of their output is included in the resulting contribution.
   However, if these tools had a significant technical influence on your contribution, you are still responsible for it per the Accountability section, and are expected to disclose this where relevant.
 
-* Use of machine translation is exempt from the requirement to understand the translated output.
-  However, the requirements of appropriate confidence in the original text, responsibility, and disclosure still apply, and you are encouraged to additionally include the original untranslated contribution.
-
 * Use of automation in a contribution clearly marked as not being ready for merge (e.g. a draft pull request) is exempt from the requirement for full self‐review, as long as some amount of review has been done and it is expected that the requirements will be met by the time it is marked as ready.
   This does not waive any other requirement.
 
