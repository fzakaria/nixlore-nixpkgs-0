From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/reminders: improve style guide reminder
Date: Sun, 11 Oct 2026 20:35:17 +0000
Message-ID: <572952.patch.70e81df28156@nixpkgs.nixlore.dev>
In-Reply-To: <572952@nixpkgs.nixlore.dev>
References: <572952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572952/commits/70e81df28156710a171309031cfdc208754f8a02
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ec81376b20c2a896250b87f093172522042d348b)
---
 ci/github-script/reminders/docs-styleguide.md | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/ci/github-script/reminders/docs-styleguide.md b/ci/github-script/reminders/docs-styleguide.md
index 7947d5fac888..db30873ca5bf 100644
--- a/ci/github-script/reminders/docs-styleguide.md
+++ b/ci/github-script/reminders/docs-styleguide.md
@@ -1,12 +1,12 @@
-Thanks for contributing to the documentation
+Thanks for contributing to the documentation.
 
-Make sure you follow the [documentation style guide](https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md), most notably:
+Follow the [documentation style guide](https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md), especially:
 
-- Show, don't tell: lead with a minimal working example; explanation follows the code.
-- No meta-commentary: don't write "This section explains how to…", just do it.
-- Imperative mood and active voice: "Run the command", not "The user should run the following command".
-- Present tense: "This creates a folder", not "This will create a folder".
-- Be confident: no hedging with "should", "might", "typically", "usually".
-- Cut filler words: "simply", "just", "easily", "basically"; "to", not "in order to".
+- Show, don’t tell. Start with a minimal working example. Explain after the code.
+- Avoid meta-commentary. Don’t write "This section explains how to…".
+- Use present tense, imperative mood, and active voice. For example: "Run the command," not "The user should run the following command."
+- Avoid vague references like "this" when the referent is unclear. Write "This command creates a folder," not "This will create a folder."
+- Be direct. Avoid "should", "might", "typically", and "usually".
+- Cut filler words like "simply", "just", "easily", and "basically". Use "to" instead of "in order to".
 
-For larger changes, like adding or removing whole sections, ask the NixOS documentation team for a review.
+For larger changes, such as adding or removing whole sections, ask the NixOS documentation team for review.
