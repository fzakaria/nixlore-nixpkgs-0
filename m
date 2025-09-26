From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] CONTRIBUTING: discourage style reviews not based on written rules
Date: Fri, 26 Sep 2025 09:32:34 +0000
Message-ID: <446288.patch.dcc11874f804@nixpkgs.nixlore.dev>
In-Reply-To: <446288@nixpkgs.nixlore.dev>
References: <446288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446288/commits/dcc11874f804507e52dcb34fabeb4f7e411e9316
X-GitHub-Login: DannyDannyDanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 0508d2639de1..a1426bb2a014 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -661,6 +661,12 @@ If you have any problems with formatting, please ping the [formatting team](http
   As an exception, an explicit conditional expression with null can be used when fixing a important bug without triggering a mass rebuild.
   If this is done a follow up pull request _should_ be created to change the code to `lib.optional(s)`.
 
+- Any style choices not covered here but that can be expressed as general rules should be left at the discretion of the authors of changes and _not_ commented in reviews.
+  The purpose of this is:
+   - to avoid churn as contributors with different style preferences undo each other's changes,
+   - to ensure that style rules are written down and consistent (and can thus be followed when authoring changes, reducing review cycles),
+   - and to encourage reviews to focus on more impactful considerations.
+
 # Practical contributing advice
 
 To contribute effectively and efficiently, you need to be aware of how the process generally works.
