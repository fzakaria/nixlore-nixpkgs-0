From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc: Add lib.strings.toShellVar' and lib.strings.toShellVars' to release notes
Date: Mon, 29 Jun 2026 14:03:26 +0000
Message-ID: <536670.patch.6e0e0f082254@nixpkgs.nixlore.dev>
In-Reply-To: <536670@nixpkgs.nixlore.dev>
References: <536670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536670/commits/6e0e0f0822547b120f7a6949e46d29ca6a1c0296
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0de5d13ed18a..e4a7bbc76079 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -283,4 +283,4 @@
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.11-lib-additions-improvements}
 
-- Create the first release note entry in this section!
+- `lib.strings.toShellVar'` and `lib.strings.toShellVars'` have been added. They are similar to `lib.strings.toShellVar` and `lib.strings.toShellVars`, but with an additional feature: they allow you to easily make all of the variables that you create exported variables, read-only variables or both.
