From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-gitter: init at 0.63.0
Date: Fri, 10 Apr 2026 15:53:23 +0000
Message-ID: <508523.c4225005071@nixpkgs.nixlore.dev>
In-Reply-To: <508523@nixpkgs.nixlore.dev>
References: <508523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508523#issuecomment-4225005071
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508523`
Commit: [`ec6a1ada584d4c8e11d010adb9fa3c1ff86c376a`](https://github.com/NixOS/nixpkgs/commit/ec6a1ada584d4c8e11d010adb9fa3c1ff86c376a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec6a1ada584d4c8e11d010adb9fa3c1ff86c376a..pull/508523/head))
Merge: [`085af96b7cdce4e91799d39b2d3c1c3ab615a6f6`](https://github.com/NixOS/nixpkgs/commit/085af96b7cdce4e91799d39b2d3c1c3ab615a6f6)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/24251225765

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508523-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/mnsv6r2hr34rwixa4jjbvknc8pgg8gq3-multi-gitter-0.63.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508523-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/5dsszblq734p5r3ypmn6yw3v83m9jcnq-multi-gitter-0.63.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508523-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/3fm5fvl6zawxg1rkh23bqbn85piw8n9a-multi-gitter-0.63.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- multi-gitter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- multi-gitter

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- multi-gitter

---

Error logs: `x86_64-darwin`

multi-gitter
<pre>time=&quot;2026-04-10T15:52:16Z&quot; level=info msg=&quot;Pushing changes to remote&quot; repo=owner/existing-branch
time=&quot;2026-04-10T15:52:17Z&quot; level=info msg=&quot;Creating pull request&quot; repo=owner/existing-branch
time=&quot;2026-04-10T15:52:17Z&quot; level=info msg=&quot;Cloning and running script&quot; repo=owner/existing-pr
time=&quot;2026-04-10T15:52:18Z&quot; level=info msg=&quot;Pushing changes to remote&quot; repo=owner/existing-pr
time=&quot;2026-04-10T15:52:18Z&quot; level=info msg=&quot;Updating pull request since one is already open&quot; repo=owner/existing-pr
time=&quot;2026-04-10T15:52:18Z&quot; level=info msg=&quot;Cloning and running script&quot; repo=owner/no-change-1
time=&quot;2026-04-10T15:52:19Z&quot; level=info msg=&quot;no data was changed&quot; repo=owner/no-change-1
time=&quot;2026-04-10T15:52:19Z&quot; level=info msg=&quot;Cloning and running script&quot; repo=owner/no-change-2
time=&quot;2026-04-10T15:52:20Z&quot; level=info msg=&quot;no data was changed&quot; repo=owner/no-change-2

--- FAIL: TestTable (104.61s)
    --- FAIL: TestTable/cmd_parallel (7.07s)
        table_test.go:510:
            	Error Trace:	/nix/build/nix-24937-415519653/source/tests/table_test.go:510
            	            				/nix/build/nix-24937-415519653/source/tests/table_test.go:1631
            	Error:      	&quot;6995&quot; is not less than &quot;5000&quot;
            	Test:       	TestTable/cmd_parallel
FAIL
FAIL	github.com/lindell/multi-gitter/tests	122.364s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- multi-gitter
