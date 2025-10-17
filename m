From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/24] doc/php: fix typo
Date: Fri, 17 Oct 2025 13:44:21 +0000
Message-ID: <452933.patch.48bc243a6338@nixpkgs.nixlore.dev>
In-Reply-To: <452933@nixpkgs.nixlore.dev>
References: <452933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452933/commits/48bc243a6338381a24e0317b8ee3252cfcba86f2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Blui42 <61911304+Blui42@users.noreply.github.com>
---
 doc/languages-frameworks/php.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
index a61c27db84a3..988fa659f0aa 100644
--- a/doc/languages-frameworks/php.section.md
+++ b/doc/languages-frameworks/php.section.md
@@ -216,7 +216,7 @@ In Nix, there are multiple approaches to building a Composer-based project.
 
 ::: {.warning}
 `buildComposerProject2` has a [known bug](https://github.com/NixOS/nixpkgs/issues/451395)
-where the `vendorHash` changes every a Composer release happens that changes the
+where the `vendorHash` changes every time a Composer release happens that changes the
 `autoload.php` or vendored composer code.
 :::
 
