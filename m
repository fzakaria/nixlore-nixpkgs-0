From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README: consistency re maintainers for package updates
Date: Tue, 06 Oct 2026 10:54:21 +0000
Message-ID: <570838.patch.bb575c8086b6@nixpkgs.nixlore.dev>
In-Reply-To: <570838@nixpkgs.nixlore.dev>
References: <570838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570838/commits/bb575c8086b65085e2c69d01e25e1ff18bd8d138
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 64db4d240e8f (pkgs/README.md: clarify when meta.maintainers should be
set, 2023-10-20) and f0211b7c292e (Merge pull request #262143 from
Lurkki14/readme, 2023-10-20), the pkgs README file was updated to
clarify that packages only needed a maintainer if they were new
packages, and that package updates don't inherently require a
maintainer.

Update the review process documentation for package updates to match,
removing the assertion that "If the package has no maintainer, a
maintainer must be set", since that's inconsistent with the changes
referenced above, and seems to be inconsistent with the current practice
in Nixpkgs.
---
 pkgs/README.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 258e0786895d..ca6b766ced47 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -1166,10 +1166,8 @@ Reviewing process:
 - Ensure that the commit text [fits the guidelines](../CONTRIBUTING.md#commit-conventions).
 - Ensure that the package maintainers are notified.
   - The continuous integration system will make GitHub notify users based on the submitted changes, but it can happen that it misses some of the package maintainers.
-- Ensure that the meta field information [fits the guidelines](#meta-attributes) and is correct:
+- Ensure that the meta field information [fits the guidelines](#meta-attributes) and is correct.
   - License can change with version updates, so it should be checked to match the upstream license.
-  - If the package has no maintainer, a maintainer must be set.
-    This can be the update submitter or a community member that accepts to take maintainership of the package.
 - Verify any change of upstream.
   - If switching from e.g. PyPi to GitHub, verify that the repo is the official one.
   - If switching to a fork, check with external sources like other package repositories for community consensus.
