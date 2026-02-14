From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Sat, 14 Feb 2026 10:02:11 +0000
Message-ID: <483141.c3901613532@nixpkgs.nixlore.dev>
In-Reply-To: <483141@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#issuecomment-3901613532
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483141`
Commit: `a08c87fa5ab53bc435cab079c538b2fd31af26bd`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xla

---
### `aarch64-linux`

  :x: 1 package failed to build:

- xla

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- xla

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- xla

---

Error logs: `aarch64-linux`

xla
<pre>Warning: skipping import of repository &#x27;jsoncpp_git&#x27; because it already exists.
Computing main repo mapping:
Loading:
Loading: 0 packages loaded
Analyzing: 4 targets (4 packages loaded, 0 targets configured)
Analyzing: 4 targets (4 packages loaded, 0 targets configured)

Analyzing: 4 targets (137 packages loaded, 2681 targets configured)

Analyzing: 4 targets (142 packages loaded, 7906 targets configured)

Analyzing: 4 targets (142 packages loaded, 7906 targets configured)

ERROR: /build/output/external/local_config_cc/BUILD: no such target &#x27;@@local_config_cc//:cc-compiler-k8&#x27;: target &#x27;cc-compiler-k8&#x27; not declared in package &#x27;&#x27; defined by /build/output/external/local_config_cc/BUILD
ERROR: /build/source/xla/pjrt/BUILD:179:11: Target &#x27;//xla/pjrt:pjrt_client&#x27; depends on toolchain &#x27;@@local_config_cc//:cc-compiler-k8&#x27;, which cannot be found: no such target &#x27;@@local_config_cc//:cc-compiler-k8&#x27;: target &#x27;cc-compiler-k8&#x27; not declared in package &#x27;&#x27; defined by /build/output/external/local_config_cc/BUILD&#x27;
ERROR: Analysis of target &#x27;//xla/pjrt:pjrt_client&#x27; failed; build aborted: Analysis failed
INFO: Elapsed time: 7.398s, Critical Path: 0.04s
INFO: 1 process: 1 internal.
ERROR: Build did NOT complete successfully
</pre>
