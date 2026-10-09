From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] doc/styleguide: explain rendering of line breaks
Date: Fri, 09 Oct 2026 09:16:16 +0000
Message-ID: <572065.patch.610f5398f287@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/610f5398f2879caa3dfd2f4cf156b3b5a3b3bfe6
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/styleguide.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/styleguide.md b/doc/styleguide.md
index d7dfd555dcd1..70d1700940d7 100644
--- a/doc/styleguide.md
+++ b/doc/styleguide.md
@@ -323,6 +323,9 @@ This makes reviews and suggestions much easier, since GitHub's review system is
 It also helps identifying long sentences at a glance.
 This is [semantic line break](https://sembr.org/).
 
+A single line break on source markdown renders output in the same line.
+Two consecutive line breaks will render a line break in the output.
+
 Not everything has been migrated to this format yet.
 Please always use it for new content.
 When changing existing content, update formatting if possible, but avoid excessive diffs.
