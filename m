From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github: Bump korthout/backport-action from 4.7.1 to 5.0.0
Date: Fri, 20 Nov 2026 22:54:23 +0000
Message-ID: <591055.patch.a9d33a5cd36a@nixpkgs.nixlore.dev>
In-Reply-To: <591055@nixpkgs.nixlore.dev>
References: <591055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591055/commits/a9d33a5cd36aa547fe6b51fd8e4fd7d67a4e9eea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.7.1 to 5.0.0.
- [Release notes](https://github.com/korthout/backport-action/releases)
- [Commits](https://github.com/korthout/backport-action/compare/0ebd44f9c79a4a0a171200dcdcceec3ed9ca732f...ad272ff24e4a8593bf18a951a154ae6af93b26b8)

---
updated-dependencies:
- dependency-name: korthout/backport-action
  dependency-version: 5.0.0
  dependency-type: direct:production
  update-type: version-update:semver-major
...

Signed-off-by: dependabot[bot] <support@github.com>
(cherry picked from commit bc249773e5a4bf7d2d0666f721906ea1619bb8f4)
---
 .github/workflows/backport.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index d99c1be9817e..599fd0b03944 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -54,7 +54,7 @@ jobs:
 
       - name: Create backport PRs
         id: backport
-        uses: korthout/backport-action@0ebd44f9c79a4a0a171200dcdcceec3ed9ca732f # v4.7.1
+        uses: korthout/backport-action@ad272ff24e4a8593bf18a951a154ae6af93b26b8 # v5.0.0
         with:
           # Config README: https://github.com/korthout/backport-action#backport-action
           add_author_as_reviewer: true
