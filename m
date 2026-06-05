From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] uutils-coreutils-noprefix: 0.8.0 -> 0.9.0
Date: Fri, 05 Jun 2026 06:36:06 +0000
Message-ID: <528230.c4628878194@nixpkgs.nixlore.dev>
In-Reply-To: <528230@nixpkgs.nixlore.dev>
References: <528230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528230#issuecomment-4628878194
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528230`
Commit: `813a27972299b704abd7ba4bea3a85f9c0a9d0ee`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- amp-cli
- beam29Packages.livebook
- beamMinimal29Packages.livebook
- duplicati
- ghui
- gleam

  :white_check_mark: 15 packages built:

- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- filen-cli
- gitlab-duo
- gowebly
- jxscout
- models-dev
- mystmd
- rcodesign
- t3code
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- amp-cli
- beam29Packages.livebook
- beamMinimal29Packages.livebook
- duplicati
- ghui
- gleam

  :white_check_mark: 18 packages built:

- atuin-desktop
- beam27Packages.livebook
- beam28Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- bun
- filen-cli
- gitlab-duo
- gowebly
- jxscout
- models-dev
- mystmd
- opencode
- opencode-desktop
- rcodesign
- t3code
- uutils-coreutils
- uutils-coreutils-noprefix

---

amp-cli
<pre>copying path &#x27;/nix/store/hcqcg1vnmxbw8yp1lh9bvkcqq5zwhc29-ICU-76142.3.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/miys1z1q9dgds5gvr5n2nr3nq5bp7jmw-rcodesign-0.29.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
Using versionCheckHook
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 0.0.1779094967-g3f6594 in the output of the command /nix/store/c1z51cxija7fx0xglyzgplljaj1gl2b9-amp-cli-0.0.1779094967-g3f6594/bin/amp --version
warn: CPU lacks AVX support, strange crashes may occur. Reinstall Bun or use *-baseline build:
  https://github.com/oven-sh/bun/releases/download/bun-v1.3.14/bun-darwin-x64-baseline.zip</pre>

gleam
<pre>Hello, Joe!
   Compiled in 0.69s
test tests::escript_without_main_function ... ok
test tests::escript_success ... ok

failures:

---- tests::escript_success_with_dependency stdout ----

thread &#x27;tests::escript_success_with_dependency&#x27; (19769000) panicked at test-commands/src/tests.rs:18:46:
should compile successfully: DependencyResolutionError(&quot;An error occurred while choosing the version of argv: error sending request for url (https://repo.hex.pm/packages/argv)&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    tests::escript_success_with_dependency

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.51s

error: test failed, to rerun pass `-p test-commands --lib`</pre>

---

amp-cli
<pre>copying path &#x27;/nix/store/bby46d3qcrrllnrq9k3vbha1hqcyayl1-ICU-76142.3.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/6mlcwv8raqka1xh7186w5g8qyqia5z46-rcodesign-0.29.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
Using versionCheckHook
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: installCheckPhase
Executing versionCheckPhase
Did not find version 0.0.1779094967-g3f6594 in the output of the command /nix/store/wkc63vajzb5vz2s5h06gssr0w67xdm75-amp-cli-0.0.1779094967-g3f6594/bin/amp --version
</pre>

gleam
<pre>test tests::escript_without_main_function ... ok
test tests::escript_with_wrong_arity_main_function ... ok
Hello, Joe!
test tests::escript_success ... ok

failures:

---- tests::escript_success_with_dependency stdout ----

thread &#x27;tests::escript_success_with_dependency&#x27; (46465682) panicked at test-commands/src/tests.rs:18:46:
should compile successfully: DependencyResolutionError(&quot;An error occurred while choosing the version of argv: error sending request for url (https://repo.hex.pm/packages/argv)&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    tests::escript_success_with_dependency

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.92s

error: test failed, to rerun pass `-p test-commands --lib`</pre>
