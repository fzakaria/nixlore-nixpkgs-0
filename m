From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_redumper:_709_=E2=86=92_720,_enable_on_Darwin?=
Date: Sun, 31 May 2026 13:11:07 +0000
Message-ID: <526210.r4396911303@nixpkgs.nixlore.dev>
In-Reply-To: <526210@nixpkgs.nixlore.dev>
References: <526210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526210#pullrequestreview-4396911303
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution! Have a couple of suggestions. Can't test Darwin myself.

While we're modernizing it, can you throw in a `versionCheckHook` to the nativeBuildInputs and a `doInstallCheck = true;` as well?

LGTM. Dumping working fine with these changes.

## `nixpkgs-review` result for [#526210](https://github.com/NixOS/nixpkgs/pull/526210)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526210`
Commit: [`032ced28014685e2ef079f558ecd6cc61a09125f`](https://github.com/NixOS/nixpkgs/commit/032ced28014685e2ef079f558ecd6cc61a09125f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/032ced28014685e2ef079f558ecd6cc61a09125f..pull/526210/head))
Merge: [`dd39483ab20196c886a1eae4416f28e17eb638d4`](https://github.com/NixOS/nixpkgs/commit/dd39483ab20196c886a1eae4416f28e17eb638d4)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/26713111543

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- redumper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- redumper

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- redumper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- redumper
