From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glang: init at 0.2.0
Date: Mon, 20 Oct 2025 19:10:06 +0000
Message-ID: <453737.c3423391525@nixpkgs.nixlore.dev>
In-Reply-To: <453737@nixpkgs.nixlore.dev>
References: <453737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453737#issuecomment-3423391525
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453737`
Commit: [`7c2c924887debe1903ace6e27d56cffb7d9be5ee`](https://github.com/NixOS/nixpkgs/commit/7c2c924887debe1903ace6e27d56cffb7d9be5ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c2c924887debe1903ace6e27d56cffb7d9be5ee..pull/453737/head))
Merge: [`4b19da8016b474379270c50840564153523f53d5`](https://github.com/NixOS/nixpkgs/commit/4b19da8016b474379270c50840564153523f53d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18661910516

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453737-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6xfzn4d057z7d86y2j8sby6wv3h1f40i-glang-0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453737-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2kdrvkk9x7d8y5425p45cnfdf3zp7g1-glang-0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glang

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- glang

---

Error logs: `x86_64-darwin`

glang
<pre>Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-6167-3989905848/ in /nix/store/8q587yxhrhslc50lm21sjwc12jsra8dv-glang-0.1...
patching script interpreter paths in /nix/store/8q587yxhrhslc50lm21sjwc12jsra8dv-glang-0.1
stripping (with command strip and flags -S) in  /nix/store/8q587yxhrhslc50lm21sjwc12jsra8dv-glang-0.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.1 in the output of the command /nix/store/8q587yxhrhslc50lm21sjwc12jsra8dv-glang-0.1/bin/glang --help

thread &#x27;main&#x27; panicked at crates/glang-package-manager/src/manager.rs:33:42:
Unable to build &#x27;.glang&#x27; configuration directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Did not find version 0.1 in the output of the command /nix/store/8q587yxhrhslc50lm21sjwc12jsra8dv-glang-0.1/bin/glang --version

thread &#x27;main&#x27; panicked at crates/glang-package-manager/src/manager.rs:33:42:
Unable to build &#x27;.glang&#x27; configuration directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- glang

---

Error logs: `aarch64-darwin`

glang
<pre>Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-7088-3707401684/ in /nix/store/04ahdpf9glyx51ghcimdch9ijqpakm55-glang-0.1...
patching script interpreter paths in /nix/store/04ahdpf9glyx51ghcimdch9ijqpakm55-glang-0.1
stripping (with command strip and flags -S) in  /nix/store/04ahdpf9glyx51ghcimdch9ijqpakm55-glang-0.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.1 in the output of the command /nix/store/04ahdpf9glyx51ghcimdch9ijqpakm55-glang-0.1/bin/glang --help

thread &#x27;main&#x27; panicked at crates/glang-package-manager/src/manager.rs:33:42:
Unable to build &#x27;.glang&#x27; configuration directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Did not find version 0.1 in the output of the command /nix/store/04ahdpf9glyx51ghcimdch9ijqpakm55-glang-0.1/bin/glang --version

thread &#x27;main&#x27; panicked at crates/glang-package-manager/src/manager.rs:33:42:
Unable to build &#x27;.glang&#x27; configuration directory: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>
