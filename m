From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsel: init at 3.1.0
Date: Mon, 02 Mar 2026 16:18:57 +0000
Message-ID: <495743.c3985374054@nixpkgs.nixlore.dev>
In-Reply-To: <495743@nixpkgs.nixlore.dev>
References: <495743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495743#issuecomment-3985374054
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495743`
Commit: `ed88aed9574d094e993aea237870f2bcc640d918`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fsel

---

Error logs: `aarch64-darwin`

fsel
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing cargoBuildHook
cargoBuildHook flags: -j 10 --target aarch64-apple-darwin --offline --profile release
error: failed to run `rustc` to learn about target-specific information

Caused by:
  process didn&#x27;t exit successfully: `/nix/store/vr06n2an2is7g68vl31j6hf0r2agxmlk-cargo-auditable-0.7.2/bin/cargo-auditable rustc - --crate-name ___ --print=file-names -Cforce-frame-pointers=yes --target aarch64-apple-darwin --crate-type bin --crate-type rlib --crate-type dylib --crate-type cdylib --crate-type staticlib --crate-type proc-macro --print=sysroot --print=split-debuginfo --print=crate-name --print=cfg -Wwarnings` (exit status: 101)
  --- stderr
  dyld[8554]: Library not loaded: @rpath/librustc_driver-f823db364ef21741.dylib
    Referenced from: &lt;AD4FF43A-6DC5-38A8-81AC-4A18B85208FD&gt; /nix/store/.links/14kq3ks94731xgfjg6pj27hhkzrp9127dc7950z7a3lvlpjc8rx5
    Reason: tried: &#x27;/nix/store/.links/../lib/librustc_driver-f823db364ef21741.dylib&#x27; (no such file), &#x27;/nix/store/225wp7066qa3v33bw76hzlh386qfn5y7-llvm-21.1.8-lib/lib/librustc_driver-f823db364ef21741.dylib&#x27; (no such file), &#x27;/nix/store/.links/../lib/librustc_driver-f823db364ef21741.dylib&#x27; (no such file), &#x27;/nix/store/225wp7066qa3v33bw76hzlh386qfn5y7-llvm-21.1.8-lib/lib/librustc_driver-f823db364ef21741.dylib&#x27; (no such file)

  thread &#x27;main&#x27; (285622) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
  rustc was terminated by a deadly signal
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>
