From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] workflows/backport: bump korthout/backport-action from 4.1.0 to 4.2.0
Date: Sun, 15 Mar 2026 17:04:48 +0000
Message-ID: <500139.patch.336bf8d99b45@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/336bf8d99b453af5d0c3330ef9c7bffb5499e9b5
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.1.0 to 4.2.0.
- [Release notes](https://github.com/korthout/backport-action/releases)
- [Commits](https://github.com/korthout/backport-action/compare/01619ebc9a6e3f6820274221b9956b3e7365000a...4aaf0e03a94ff0a619c9a511b61aeb42adea5b02)

---
updated-dependencies:
- dependency-name: korthout/backport-action
  dependency-version: 4.2.0
  dependency-type: direct:production
  update-type: version-update:semver-minor
...

Signed-off-by: dependabot[bot] <support@github.com>
(cherry picked from commit b6430f3fa69c574b9521ffe553296e7c5e767f41)
---
 .github/workflows/backport.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 3349b9ab88a1..fb30124ba398 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -49,7 +49,7 @@ jobs:
 
       - name: Create backport PRs
         id: backport
-        uses: korthout/backport-action@01619ebc9a6e3f6820274221b9956b3e7365000a # v4.1.0
+        uses: korthout/backport-action@4aaf0e03a94ff0a619c9a511b61aeb42adea5b02 # v4.2.0
         with:
           # Config README: https://github.com/korthout/backport-action#backport-action
           copy_labels_pattern: 'severity:\ssecurity'
