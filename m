From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 07:39:55 +0000
Message-ID: <426309.patch.1014605687ad@nixpkgs.nixlore.dev>
In-Reply-To: <426309@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309/commits/1014605687ad9f1c24d613e3985b24b0b2127974
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shorter the better, because they take space - and won't be read if
too long.

The notes about the changelog or the upstream homepage are important..
but are too late to add here. They should *already* be in the commit
message - and when they are, they will be in the PR template
automatically. On a single commit PR, at least.

We'll somehow need to find a way to motivate authors to understand the
contribution guidelines *first*, before they open the PR - so that they
already have the changelog sorted out.

Also removed the duplicate "as applicable" from the Tested section. The
notion of "only when applicable" is already communicated in the inline
comment above.
---
 .github/PULL_REQUEST_TEMPLATE.md | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 85561029c86a..c442b10f9c8d 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -1,21 +1,18 @@
 
 <!--
-^ Please summarise the changes you have done and explain why they are necessary here ^
-
-For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
-For new packages please briefly describe the package or provide a link to its homepage.
+Please summarise your changes and explain why they are necessary here.
 -->
 
 ## Things done
 
-<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->
+<!-- Please check what applies. Not all of these are hard requirements. -->
 
 - Built on platform:
   - [ ] x86_64-linux
   - [ ] aarch64-linux
   - [ ] x86_64-darwin
   - [ ] aarch64-darwin
-- Tested, as applicable:
+- Tested:
   - [ ] [NixOS tests] in [nixos/tests].
   - [ ] [Package tests] at `passthru.tests`.
   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
