From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github: Bump korthout/backport-action from 4.7.0 to 4.7.1
Date: Fri, 13 Nov 2026 16:32:00 +0000
Message-ID: <587756.patch.65cd2fb86ec8@nixpkgs.nixlore.dev>
In-Reply-To: <587756@nixpkgs.nixlore.dev>
References: <587756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587756/commits/65cd2fb86ec85e1147c8d21e684b5a070a42e6e9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.7.0 to 4.7.1.
- [Release notes](https://github.com/korthout/backport-action/releases)
- [Commits](https://github.com/korthout/backport-action/compare/8560fb503c275d433c56f05a2f64850093baa9f7...0ebd44f9c79a4a0a171200dcdcceec3ed9ca732f)

---
updated-dependencies:
- dependency-name: korthout/backport-action
  dependency-version: 4.7.1
  dependency-type: direct:production
  update-type: version-update:semver-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
(cherry picked from commit 15ad2bb741bfa4c20cef03bf9792debaf2571452)
---
 .github/workflows/backport.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index eb6ef7738e22..d99c1be9817e 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -54,7 +54,7 @@ jobs:
 
       - name: Create backport PRs
         id: backport
-        uses: korthout/backport-action@8560fb503c275d433c56f05a2f64850093baa9f7 # v4.7.0
+        uses: korthout/backport-action@0ebd44f9c79a4a0a171200dcdcceec3ed9ca732f # v4.7.1
         with:
           # Config README: https://github.com/korthout/backport-action#backport-action
           add_author_as_reviewer: true
