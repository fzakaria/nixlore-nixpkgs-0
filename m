From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: open-policy-agent
Date: Mon, 28 Jul 2025 11:43:42 +0000
Message-ID: <429060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429060
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```bash
nix build "github:NixOS/nixpkgs/c9739167e686f1f605e0c2aa4241167029bb433a#open-policy-agent"
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303597092

### Relevant log output

```console
Running phase: checkPhase
?       github.com/open-policy-agent/opa        [no test files]
ok      github.com/open-policy-agent/opa/ast    0.016s
?       github.com/open-policy-agent/opa/ast/json       [no test files]
?       github.com/open-policy-agent/opa/ast/location   [no test files]
?       github.com/open-policy-agent/opa/build/generate-cli-docs        [no test files]
?       github.com/open-policy-agent/opa/build/generate-man     [no test files]
ok      github.com/open-policy-agent/opa/bundle 0.016s
?       github.com/open-policy-agent/opa/capabilities   [no test files]
ok      github.com/open-policy-agent/opa/cmd    195.050s
?       github.com/open-policy-agent/opa/cmd/formats    [no test files]
ok      github.com/open-policy-agent/opa/cmd/internal/env       0.005s
ok      github.com/open-policy-agent/opa/cmd/internal/exec      0.016s
ok      github.com/open-policy-agent/opa/compile        0.041s
?       github.com/open-policy-agent/opa/config [no test files]
?       github.com/open-policy-agent/opa/cover  [no test files]
?       github.com/open-policy-agent/opa/debug  [no test files]
?       github.com/open-policy-agent/opa/dependencies   [no test files]
?       github.com/open-policy-agent/opa/download       [no test files]
?       github.com/open-policy-agent/opa/features       [no test files]
?       github.com/open-policy-agent/opa/features/tracing       [no test files]
?       github.com/open-policy-agent/opa/features/wasm  [no test files]
ok      github.com/open-policy-agent/opa/format 0.006s
?       github.com/open-policy-agent/opa/hooks  [no test files]
?       github.com/open-policy-agent/opa/internal/bundle        [no test files]
ok      github.com/open-policy-agent/opa/internal/bundle/inspect        0.012s
?       github.com/open-policy-agent/opa/internal/cidr/merge    [no test files]
?       github.com/open-policy-agent/opa/internal/cmd/genbuiltinmetadata        [no test files]
?       github.com/open-policy-agent/opa/internal/cmd/genopacapabilities        [no test files]
?       github.com/open-policy-agent/opa/internal/cmd/genversionindex   [no test files]
ok      github.com/open-policy-agent/opa/internal/compiler      0.011s
ok      github.com/open-policy-agent/opa/internal/compiler/wasm 0.020s
?       github.com/open-policy-agent/opa/internal/compiler/wasm/opa     [no test files]
ok      github.com/open-policy-agent/opa/internal/config        0.008s
?       github.com/open-policy-agent/opa/internal/debug [no test files]
ok      github.com/open-policy-agent/opa/internal/deepcopy      0.003s
?       github.com/open-policy-agent/opa/internal/distributedtracing    [no test files]
ok      github.com/open-policy-agent/opa/internal/edittree      0.018s
ok      github.com/open-policy-agent/opa/internal/edittree/bitvector    0.007s
?       github.com/open-policy-agent/opa/internal/file/archive  [no test files]
ok      github.com/open-policy-agent/opa/internal/file/url      0.003s
?       github.com/open-policy-agent/opa/internal/future        [no test files]
ok      github.com/open-policy-agent/opa/internal/gojsonschema  0.254s
ok      github.com/open-policy-agent/opa/internal/json/patch    0.008s
ok      github.com/open-policy-agent/opa/internal/jwx/buffer    0.005s
?       github.com/open-policy-agent/opa/internal/jwx/jwa       [no test files]
ok      github.com/open-policy-agent/opa/internal/jwx/jwk       0.009s
ok      github.com/open-policy-agent/opa/internal/jwx/jws       1.231s
ok      github.com/open-policy-agent/opa/internal/jwx/jws/sign  0.006s
ok      github.com/open-policy-agent/opa/internal/jwx/jws/verify        0.005s
ok      github.com/open-policy-agent/opa/internal/lcss  0.005s
ok      github.com/open-policy-agent/opa/internal/leb128        0.003s
ok      github.com/open-policy-agent/opa/internal/logging       0.004s
ok      github.com/open-policy-agent/opa/internal/merge 0.004s
ok      github.com/open-policy-agent/opa/internal/pathwatcher   0.005s
ok      github.com/open-policy-agent/opa/internal/planner       0.028s
ok      github.com/open-policy-agent/opa/internal/presentation  0.016s
--- FAIL: TestJSONSerialization (0.00s)
    prometheus_test.go:189: unexpected extra metrics, expected 117, got 118
    prometheus_test.go:200: unexpected metric: go_godebug_non_default_behavior_allowmultiplevcs_events_total (type: map[help:The number of non-default behaviors executed by the cmd/go package due to a non-default GODEBUG=allowmultiplevcs=... setting. Sourced from /godebug/non-default-behavior/allowmultiplevcs:events. metric:[map[counter:map[createdTimestamp:2025-07-28T07:51:45.338310158Z value:0]]] name:go_godebug_non_default_behavior_allowmultiplevcs_events_total type:COUNTER])
FAIL
FAIL    github.com/open-policy-agent/opa/internal/prometheus    0.009s
FAIL
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250726.17f6bd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source`

### Notify maintainers

@nlewo @06kellyjac

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429060
