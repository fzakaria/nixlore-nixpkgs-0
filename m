From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: 1.28.2 -> 1.29.0
Date: Sun, 15 Mar 2026 20:07:17 +0000
Message-ID: <500182.c4063792357@nixpkgs.nixlore.dev>
In-Reply-To: <500182@nixpkgs.nixlore.dev>
References: <500182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500182#issuecomment-4063792357
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500182`
Commit: `05a2c0ef9caa0f959cbe1b43c1f8d895fb991097`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- cargo-dist
- cargo-msrv
- rustup

---

Error logs: `x86_64-linux`

rustup
<pre>   Doc-tests rustup

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
checkPhase completed in 19 minutes 3 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing cargoInstallHook
/nix/store/dh0ri9f6kgfw3bcfz9yvjq9mw4f3p386-rustup-1.29.0/bin /build/source
/build/source
error: could not parse settings file: &#x27;/build/.home/.rustup/settings.toml&#x27;: error parsing settings: TOML parse error at line 1, column 1
  |
1 |
  | ^
missing field `version`

ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/dh0ri9f6kgfw3bcfz9yvjq9mw4f3p386-rustup-1.29.0/share/bash-completion/completions/rustup.bash&#x27; does not exist or has zero size</pre>
