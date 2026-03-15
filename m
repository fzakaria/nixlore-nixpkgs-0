From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] workflows/backport: request review from original PR author
Date: Sun, 15 Mar 2026 17:04:49 +0000
Message-ID: <500139.patch.87a695f5c957@nixpkgs.nixlore.dev>
In-Reply-To: <500139@nixpkgs.nixlore.dev>
References: <500139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500139/commits/87a695f5c95766fc41b3f110b19c8ad65f40019f
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f08fc3c7ef9ca9aa6e7e4acc94ce4078745f3b8)
---
 .github/workflows/backport.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index fb30124ba398..42e9a8ef635b 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -52,6 +52,7 @@ jobs:
         uses: korthout/backport-action@4aaf0e03a94ff0a619c9a511b61aeb42adea5b02 # v4.2.0
         with:
           # Config README: https://github.com/korthout/backport-action#backport-action
+          add_author_as_reviewer: true
           copy_labels_pattern: 'severity:\ssecurity'
           github_token: ${{ steps.app-token.outputs.token }}
           pull_description: |-
