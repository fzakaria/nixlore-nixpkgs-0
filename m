From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leviculum: init at 0.6.0
Date: Sun, 14 Jun 2026 20:51:18 +0000
Message-ID: <531781.c4703014230@nixpkgs.nixlore.dev>
In-Reply-To: <531781@nixpkgs.nixlore.dev>
References: <531781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531781#issuecomment-4703014230
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531781`
Commit: `47dd054c6e099bf12c6c7e7a52b4198d3f5aa4b2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- leviculum

---

leviculum
<pre>Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0
shrinking /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/lib/libreticulum_ffi.so
shrinking /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin/lnsd
shrinking /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin/reticulum-integ
shrinking /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin/auto-crossmachine-test
shrinking /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin/lora-proxy
shrinking /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin/lns
shrinking /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin/lncp
checking for references to /build/ in /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0...
patching script interpreter paths in /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0
stripping (with command strip and flags -S -p) in  /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/lib /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
versionCheckHook: Package `leviculum` does not have the `meta.mainProgram` attribute. We&#x27;ll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Should the binary that outputs the intended version differ from `meta.mainProgram`, consider setting `versionCheckProgram` instead.
versionCheckHook: /nix/store/8i73p8f7yha1m7hff3plcclbxp4dmqfj-leviculum-0.6.0/bin/leviculum was not found, or is not an executable</pre>
