From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING: explicitly allow AI for limited copy editing
Date: Tue, 17 Nov 2026 00:36:28 +0000
Message-ID: <589256.patch.dbfa7ac3eb59@nixpkgs.nixlore.dev>
In-Reply-To: <589256@nixpkgs.nixlore.dev>
References: <589256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589256/commits/dbfa7ac3eb59ef0433cc705e1ee661d30a2cb713
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have considered moderate amounts of AI use for copy editing covered
by this bullet anyways.

But people seemed unclear on this.
---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 587ae1a55334..3197aa0e36de 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -965,7 +965,7 @@ The following situations are fully or partially exempt:
 
 * Use of standard community automation is exempt, such as `nix-update`, the official Nixpkgs CI bots, the @r-ryantm update bot, other maintainer‐approved bots that run update scripts, and the Nixpkgs security tracker bot.
 
-* Use of AI tools for research, testing, debugging, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.
+* Use of AI tools for research, testing, debugging, or private review (for feedback on code or prose writing) is out of scope, if no substantial amount of their output is included in the resulting contribution.
   However, if these tools had a significant technical influence on your contribution, you are still responsible for it per the Accountability section, and are expected to disclose this where relevant.
 
 * Use of machine translation is exempt from the requirement to understand the translated output, and from the ban in the ["Use of LLM output in prose" section above](#use-of-llm-output-in-prose).
