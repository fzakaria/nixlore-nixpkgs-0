From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] forgejo: 14.0.2 -> 14.0.3, forgejo-lts: 11.0.10 -> 11.0.11
Date: Mon, 09 Mar 2026 15:30:26 +0000
Message-ID: <498221.c4024624740@nixpkgs.nixlore.dev>
In-Reply-To: <498221@nixpkgs.nixlore.dev>
References: <498221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498221#issuecomment-4024624740
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498221 --additional-package forgejo.tests --additional-package forgejo-lts.tests`
Commit: `7d2076a85446daece7a2f8271e88bd267b233c60`

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- forgejo
- forgejo-lts
- forgejo-lts.data
- forgejo-lts.tests.mysql
- forgejo-lts.tests.postgres
- forgejo-lts.tests.sqlite3
- forgejo.data
- forgejo.tests.mysql
- forgejo.tests.postgres
- forgejo.tests.sqlite3

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- forgejo
- forgejo-lts
- forgejo-lts.data
- forgejo-lts.tests.mysql
- forgejo-lts.tests.postgres
- forgejo-lts.tests.sqlite3
- forgejo.data
- forgejo.tests.mysql
- forgejo.tests.postgres
- forgejo.tests.sqlite3

---

Error logs: `aarch64-linux`

forgejo
<pre>hint:
hint: Disable this message with &quot;git config set advice.defaultBranchName false&quot;
Initialized empty Git repository in /build/source/.git/
# cd /build/source; git -c log.showsignature=false log -1 --format=%H:%ct
fatal: your current branch &#x27;master&#x27; does not have any commits yet
?       forgejo.org     [no test files]
ok      forgejo.org/build/codeformat    0.016s
ok      forgejo.org/build/lint-locale   0.045s
?       forgejo.org/build/lint-locale-usage     [no test files]
ok      forgejo.org/build/lint-locale-usage/bin 0.295s
ok      forgejo.org/cmd 2.459s
ok      forgejo.org/cmd/forgejo 0.625s
?       forgejo.org/contrib/environment-to-ini  [no test files]
ok      forgejo.org/models      10.281s
ok      forgejo.org/models/actions      9.104s
ok      forgejo.org/models/activities   2.459s
?       forgejo.org/models/admin        [no test files]
ok      forgejo.org/models/asymkey      1.392s
ok      forgejo.org/models/auth 8.088s
ok      forgejo.org/models/avatars      2.342s</pre>

forgejo-lts
<pre>Running phase: checkPhase
hint: Using &#x27;master&#x27; as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint:
hint:   git config --global init.defaultBranch &lt;name&gt;
hint:
hint: Names commonly chosen instead of &#x27;master&#x27; are &#x27;main&#x27;, &#x27;trunk&#x27; and
hint: &#x27;development&#x27;. The just-created branch can be renamed via this command:
hint:
hint:   git branch -m &lt;name&gt;
hint:
hint: Disable this message with &quot;git config set advice.defaultBranchName false&quot;
Initialized empty Git repository in /build/source/.git/
fatal: Not a valid object name HEAD
fatal: Not a valid object name HEAD
fatal: Not a valid object name HEAD
# cd /build/source; git -c log.showsignature=false log -1 --format=%H:%ct
fatal: your current branch &#x27;master&#x27; does not have any commits yet
?       forgejo.org     [no test files]</pre>
