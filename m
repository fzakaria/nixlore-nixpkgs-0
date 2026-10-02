From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] .github: Bump actions/checkout in /.github/actions/checkout
Date: Fri, 02 Oct 2026 13:30:56 +0000
Message-ID: <569452.patch.499e2657cb65@nixpkgs.nixlore.dev>
In-Reply-To: <569452@nixpkgs.nixlore.dev>
References: <569452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569452/commits/499e2657cb65b1ae39b7211dd8fba1551ca3d7a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 6.0.3 to 7.0.1.
- [Release notes](https://github.com/actions/checkout/releases)
- [Changelog](https://github.com/actions/checkout/blob/main/CHANGELOG.md)
- [Commits](https://github.com/actions/checkout/compare/df4cb1c069e1874edd31b4311f1884172cec0e10...3d3c42e5aac5ba805825da76410c181273ba90b1)

---
updated-dependencies:
- dependency-name: actions/checkout
  dependency-version: 7.0.1
  dependency-type: direct:production
  update-type: version-update:semver-major
...

Signed-off-by: dependabot[bot] <support@github.com>
(cherry picked from commit 03b746c7ad4347769882436981bb6ae5a07ad10a)
---
 .github/actions/checkout/action.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index ab8c663e0f0e..60171fee28d4 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -15,7 +15,7 @@ runs:
   steps:
     # We don't actually need anything in this directory, but we need a small
     # sparse checkout, and this directory is small.
-    - uses: actions/checkout@df4cb1c069e1874edd31b4311f1884172cec0e10 # v6.0.3
+    - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
       with:
         persist-credentials: false
         sparse-checkout: .github/actions
