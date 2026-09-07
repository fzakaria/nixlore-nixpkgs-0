From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/README: emphasize how to join the nixpkgs-maintainers team
Date: Mon, 07 Sep 2026 02:03:12 +0000
Message-ID: <560741.patch.14ed584ccd94@nixpkgs.nixlore.dev>
In-Reply-To: <560741@nixpkgs.nixlore.dev>
References: <560741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560741/commits/14ed584ccd949ec95546fdbd81b230af496dd984
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
(cherry picked from commit a13a918cc2732abbcdaac08243680ec6ab822e48)
---
 maintainers/README.md | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 13d5485d318d..cb51805f3fe6 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -34,6 +34,13 @@ In order to do so, add yourself to the [`maintainer-list.nix`](./maintainer-list
 If you're adding yourself as a maintainer as part of another PR (in which you become a maintainer of a package, for example), make your change to
 `maintainer-list.nix` in a separate commit titled `maintainers: add <handle>`.
 
+Once the PR is merged you will automatically get invited to join the [NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) GitHub team.
+By joining, we will be able to ping you for review, and you will get some triaging rights in the nixpkgs repository, like the ability to close and reopen issues made by others and managing labels, as well as invoke the merge bot on eligible PRs.
+
+> [!NOTE]
+> The automatic GitHub team invite is usually only sent by email, and is only valid for one week!
+> Should it expire, please request a new one by following the instructions [here](https://github.com/NixOS/rfc39-record/blob/main/README.md#requesting-a-new-invitation).
+
 ### Losing maintainer status
 
 Maintainers who have become inactive can be removed.
@@ -54,11 +61,6 @@ This process is subject to error however, so we encourage PR authors to notify t
 Maintainers can also invoke the [nixpkgs-merge-bot](../ci/README.md#nixpkgs-merge-bot) to merge pull requests targeting packages they are the maintainer of, which satisfy the current security [constraints](../ci/README.md#merge-bot-constraints).
 Examples: [#397273](https://github.com/NixOS/nixpkgs/pull/397273#issuecomment-2789382120) and [#377027](https://github.com/NixOS/nixpkgs/pull/377027#issuecomment-2614510869)
 
-New maintainers will automatically get invited to join the [NixOS/nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) GitHub team.
-By joining, you will get some triaging rights in the nixpkgs repository, like the ability to close and reopen issues made by others, and managing labels.
-However, the GitHub team invite is usually only sent by email, and is only valid for one week!
-Should it expire, please request a new one by following the instructions [here](https://github.com/NixOS/rfc39-record/blob/main/README.md).
-
 ### Unofficial maintainer tooling
 
 [zh.fail](https://zh.fail/failed/overview.html) tracks all package build failures on `master` grouped by maintainer.
