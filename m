From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/docs-styleguide: Use more common spelling of "style guide"
Date: Mon, 28 Sep 2026 12:20:39 +0000
Message-ID: <567855.patch.fbc042c0acaf@nixpkgs.nixlore.dev>
In-Reply-To: <567855@nixpkgs.nixlore.dev>
References: <567855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567855/commits/fbc042c0acaf9eb6829579fe11bf0dfb215cd735
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
[trend](https://trends.google.com/explore?q=styleguide%2Cstyle%2520guide&date=all&geo=Worldwide)
for one indication that the new spelling is much more common.

Conflicts not backported:
  doc/README.md
  doc/styleguide.md

These files have diverged on master vs 26.05.

Not-cherry-picked-because: only backporting CI changes from 795f334f0756efc2cc5d5da66edd20256291085b
---
 ci/github-script/reminders/docs-styleguide.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/github-script/reminders/docs-styleguide.md b/ci/github-script/reminders/docs-styleguide.md
index d42fc5265e11..7947d5fac888 100644
--- a/ci/github-script/reminders/docs-styleguide.md
+++ b/ci/github-script/reminders/docs-styleguide.md
@@ -1,6 +1,6 @@
 Thanks for contributing to the documentation
 
-Make sure you follow the [documentation styleguide](https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md), most notably:
+Make sure you follow the [documentation style guide](https://github.com/NixOS/nixpkgs/blob/master/doc/styleguide.md), most notably:
 
 - Show, don't tell: lead with a minimal working example; explanation follows the code.
 - No meta-commentary: don't write "This section explains how to…", just do it.
