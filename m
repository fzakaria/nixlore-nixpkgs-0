From: "darkprof83" <darkprof83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] .github: Bump actions/github-script from 8.0.0 to 9.0.0
Date: Wed, 27 Aug 2025 08:50:24 +0000
Message-ID: <437452.patch.ad144548340b@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/ad144548340b75334430ee51fa5bae2fb20bd91f
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/github-script](https://github.com/actions/github-script) from 8.0.0 to 9.0.0.
- [Release notes](https://github.com/actions/github-script/releases)
- [Commits](https://github.com/actions/github-script/compare/v8...3a2844b7e9c422d3c10d287c895573f7108da1b3)

---
updated-dependencies:
- dependency-name: actions/github-script
  dependency-version: 9.0.0
  dependency-type: direct:production
  update-type: version-update:semver-major
...

Signed-off-by: dependabot[bot] <support@github.com>
(cherry picked from commit c39cb78c7a5f44e2b10dfe10a995406aaebe25c2)
---
 .github/workflows/check.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index d246f8ad061e..bd640e5f530e 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -91,7 +91,7 @@ jobs:
         run: gh api /rate_limit | jq
 
       - name: Discourage manual edits to certain files
-        uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
+        uses: actions/github-script@3a2844b7e9c422d3c10d287c895573f7108da1b3 # v9.0.0
         with:
           script: |
             require('./trusted/ci/github-script/manual-file-edits.js')({
