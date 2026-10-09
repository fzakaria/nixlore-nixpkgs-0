From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] doc/{readme,styleguide}: change placement of `one sentence per line`
Date: Fri, 09 Oct 2026 09:16:09 +0000
Message-ID: <572065.patch.f3f65328420a@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/f3f65328420a6c77a3c78ddb34c529dcd91b58e7
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This applies to all kinds of documentation writing
---
 doc/README.md     | 10 ----------
 doc/styleguide.md | 10 ++++++++++
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 3bc620a208cd..861899662521 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -192,16 +192,6 @@ You, as the writer of documentation, are still in charge of its content.
 
 **For prose style, see the [documentation style guide](./styleguide.md).**
 
-### One sentence per line
-
-Put each sentence in its own line.
-This makes reviews and suggestions much easier, since GitHub's review system is based on lines.
-It also helps identifying long sentences at a glance.
-
-Not everything has been migrated to this format yet.
-Please always use it for new content.
-When changing existing content, update formatting if possible, but avoid excessive diffs.
-
 ### Examples first
 
 Put examples before detailed explanations (see the [style guide](./styleguide.md) for the rationale).
diff --git a/doc/styleguide.md b/doc/styleguide.md
index aa8d0bf66f2b..97384c7fe0ae 100644
--- a/doc/styleguide.md
+++ b/doc/styleguide.md
@@ -316,6 +316,16 @@ Delete on sight:
 
 Every word must earn its place.
 
+### One sentence per line
+
+Put each sentence in its own line.
+This makes reviews and suggestions much easier, since GitHub's review system is based on lines.
+It also helps identifying long sentences at a glance.
+
+Not everything has been migrated to this format yet.
+Please always use it for new content.
+When changing existing content, update formatting if possible, but avoid excessive diffs.
+
 ### Writing procedures
 
 One instruction per sentence. Don't pack multiple actions into one sentence.
