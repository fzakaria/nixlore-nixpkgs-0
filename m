From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: 0.7.0 -> 0.7.2
Date: Fri, 07 Nov 2025 23:53:22 +0000
Message-ID: <459614.c3505408535@nixpkgs.nixlore.dev>
In-Reply-To: <459614@nixpkgs.nixlore.dev>
References: <459614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459614#issuecomment-3505408535
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459614`
Commit: [`8f8fd99478930f5874af113ce9f96ada7cdff06a`](https://github.com/NixOS/nixpkgs/commit/8f8fd99478930f5874af113ce9f96ada7cdff06a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f8fd99478930f5874af113ce9f96ada7cdff06a..pull/459614/head))
Merge: [`b4a16d3243e1849dda76cb307ec3072492a06221`](https://github.com/NixOS/nixpkgs/commit/b4a16d3243e1849dda76cb307ec3072492a06221)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19184069303

---
### `x86_64-linux`

  :x: 1 package failed to build:

- miro

---

Error logs: `x86_64-linux`

miro
<pre>
test result: ok. 24 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

Finished cargoCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/46azbi6mxc7k6bbwbg8w0ml9v14ahby3-miro-0.7.1
shrinking /nix/store/46azbi6mxc7k6bbwbg8w0ml9v14ahby3-miro-0.7.1/bin/miro-pdf
checking for references to /build/ in /nix/store/46azbi6mxc7k6bbwbg8w0ml9v14ahby3-miro-0.7.1...
patching script interpreter paths in /nix/store/46azbi6mxc7k6bbwbg8w0ml9v14ahby3-miro-0.7.1
stripping (with command strip and flags -S -p) in  /nix/store/46azbi6mxc7k6bbwbg8w0ml9v14ahby3-miro-0.7.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.7.1 in the output of the command /nix/store/46azbi6mxc7k6bbwbg8w0ml9v14ahby3-miro-0.7.1/bin/miro-pdf --version
miro 0.7.0</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- miro

---

Error logs: `aarch64-linux`

miro
<pre>
test result: ok. 24 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

Finished cargoCheckHook
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/rycf9ld136nvdm5xa3ki3snwxqkwgmm6-miro-0.7.1
shrinking /nix/store/rycf9ld136nvdm5xa3ki3snwxqkwgmm6-miro-0.7.1/bin/miro-pdf
checking for references to /build/ in /nix/store/rycf9ld136nvdm5xa3ki3snwxqkwgmm6-miro-0.7.1...
patching script interpreter paths in /nix/store/rycf9ld136nvdm5xa3ki3snwxqkwgmm6-miro-0.7.1
stripping (with command strip and flags -S -p) in  /nix/store/rycf9ld136nvdm5xa3ki3snwxqkwgmm6-miro-0.7.1/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 0.7.1 in the output of the command /nix/store/rycf9ld136nvdm5xa3ki3snwxqkwgmm6-miro-0.7.1/bin/miro-pdf --version
miro 0.7.0</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
