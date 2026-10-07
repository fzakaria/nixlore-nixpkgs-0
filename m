From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vikunja-frontend (on aarch64-linux)
Date: Wed, 07 Oct 2026 07:42:12 +0000
Message-ID: <571208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571208
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix build github:nixos/nixpkgs#vikunja
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: build of '/nix/store/g6261f2z3n05yzkb4al3am96bw6ldxgx-vikunja-frontend-2.7.0.drv^*' failed: Cannot build '/nix/store/g6261f2z3n05yzkb4al3am96bw6ldxgx-vikunja-frontend-2.7.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/b3cvan9rvfav930k5lrrcrc4ibj824i2-vikunja-frontend-2.7.0
       Last 25 log lines:
       >     123|   const {nameInput, release} = await startPendingSave()
       >     124|   await wrapper!.find('input[type="time"]').setValue('17:30')
       >
       > ⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[22/25]⎯
       >
       >  FAIL  src/views/user/settings/Mcp.test.ts > MCP settings > only shows the client guide after creation and forgets the secret on Done
       > Error: Test timed out in 5000ms.
       > If this is a long-running test, pass a timeout value as the last argument or configure it globally with "testTimeout".
       >  ❯ src/views/user/settings/Mcp.test.ts:69:2
       >      67|
       >      68| describe('MCP settings', () => {
       >      69|  it('only shows the client guide after creation and forgets the secret…
       >        |  ^
       >      70|   mountSettings()
       >      71|   await flushPromises()
       >
       > ⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[23/25]⎯
       >
       >
       >  Test Files  15 failed | 179 passed (194)
       >       Tests  25 failed | 2393 passed (2418)
       >    Start at  11:44:01
       >    Duration  1714.23s (transform 1357.30s, setup 114.28s, import 3935.82s, tests 901.14s, environment 4011.62s)
       >
       >  ELIFECYCLE  Command failed with exit code 1.
       For full logs, run:
         nix log /nix/store/g6261f2z3n05yzkb4al3am96bw6ldxgx-vikunja-frontend-2.7.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.11 (Zokor), 26.11pre1083223.c59305bab206`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/dvkr7fdq6pm782455cqqln0csi6vzr50-source`


### Notify maintainers

@leona-ya @adamcstephens

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571208
