From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] doc/styleguide: add example of one sentence per line
Date: Fri, 09 Oct 2026 09:16:24 +0000
Message-ID: <572065.patch.09051cb6900f@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/09051cb6900f706a66549198d57f2943df86e2b0
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/styleguide.md | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/doc/styleguide.md b/doc/styleguide.md
index 05233df4c966..1043fe313663 100644
--- a/doc/styleguide.md
+++ b/doc/styleguide.md
@@ -319,6 +319,20 @@ Every word must earn its place.
 ### One sentence per line
 
 Put each sentence in its own line.
+
+**Don't:**
+
+```
+Write short sentences. One per unit of thought.
+```
+
+**Do:**
+
+```
+Write short sentences.
+One per unit of thought.
+```
+
 This is [semantic line break](https://sembr.org/).
 It makes reviews and suggestions much easier, since GitHub's review system is based on lines.
 
