From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/team: Prefix PR branch with create-pull-request
Date: Tue, 28 Oct 2025 00:23:00 +0000
Message-ID: <456335.patch.72d9fc32fe1b@nixpkgs.nixlore.dev>
In-Reply-To: <456335@nixpkgs.nixlore.dev>
References: <456335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456335/commits/72d9fc32fe1b4b7613b5505d647b82a5b8ba6014
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows better scoping of branch creation restrictions
---
 .github/workflows/teams.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/teams.yml b/.github/workflows/teams.yml
index 67ffdf053a80..1cd54cd527e0 100644
--- a/.github/workflows/teams.yml
+++ b/.github/workflows/teams.yml
@@ -75,7 +75,7 @@ jobs:
           author: ${{ steps.user.outputs.git-string }}
           committer: ${{ steps.user.outputs.git-string }}
           commit-message: "maintainers/github-teams.json: Automated sync"
-          branch: github-team-sync
+          branch: pr/github-team-sync
           title: "maintainers/github-teams.json: Automated sync"
           body: |
             This is an automated PR to sync the GitHub teams with access to this repository to the `lib.teams` list.
