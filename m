From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Sat, 22 Nov 2025 06:15:34 +0000
Message-ID: <463349.c3565790978@nixpkgs.nixlore.dev>
In-Reply-To: <463349@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#issuecomment-3565790978
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463349 --additional-package immich.passthru.tests`
Commit: `97c48561dda88cc5993b1ea670763e246e6f31c2`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- immich.passthru.tests.immich

  :white_check_mark: 7 packages built:

- extism-js
- immich
- immich-cli
- immich-machine-learning
- immich-machine-learning.dist
- immich.passthru.tests.immich-vectorchord-migration
- immich.passthru.tests.immich-vectorchord-reindex

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- immich.passthru.tests.immich
- immich.passthru.tests.immich-vectorchord-migration
- immich.passthru.tests.immich-vectorchord-reindex

  :white_check_mark: 2 packages built:

- extism-js
- immich-cli

---

Error logs: `aarch64-linux`

immich.passthru.tests.immich
<pre>machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory
machine # ls: cannot access &#x27;/var/lib/immich/backups/*.sql.gz&#x27;: No such file or directory</pre>
