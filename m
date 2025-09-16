From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 142.1.0 -> 143.0; 140.2.0esr -> 140.3.0esr
Date: Tue, 16 Sep 2025 01:30:00 +0000
Message-ID: <443288.c3294522617@nixpkgs.nixlore.dev>
In-Reply-To: <443288@nixpkgs.nixlore.dev>
References: <443288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443288#issuecomment-3294522617
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
firefox-unwrapped-aarch64-darwin>  0:20.36(B /nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 1: /nix/store/gkiablz98g8k7azs59lpaqbriy64llil-wasm32-unknown-wasi-clang-wrapper-19.1.7/bin/wasm32-unknown-wasi-cc: No such file or directory(B(B
firefox-unwrapped-aarch64-darwin>  0:20.36(B make[1]: *** [/private/tmp/nix-build-firefox-unwrapped-143.0.drv-0/firefox-143.0/config/rules.mk:586: wasm2c_sandbox_wrapper.wasm] Error 127(B(B
firefox-unwrapped-aarch64-darwin>  0:20.36(B make[1]: *** Waiting for unfinished jobs....(B(B
firefox-unwrapped-aarch64-darwin>  0:20.37(B /nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 1: /nix/store/gkiablz98g8k7azs59lpaqbriy64llil-wasm32-unknown-wasi-clang-wrapper-19.1.7/bin/wasm32-unknown-wasi-c++: No such file or directory(B(B
firefox-unwrapped-aarch64-darwin>  0:20.38(B make[1]: *** [/private/tmp/nix-build-firefox-unwrapped-143.0.drv-0/firefox-143.0/config/rules.mk:676: AAFilter.wasm] Error 127(B(B
firefox-unwrapped-aarch64-darwin>  0:20.38(B make[1]: Leaving directory '/private/tmp/nix-build-firefox-unwrapped-143.0.drv-0/firefox-143.0/objdir/media/libsoundtouch/src'(B(B
firefox-unwrapped-aarch64-darwin>  0:20.38(B make: *** [/private/tmp/nix-build-firefox-unwrapped-143.0.drv-0/firefox-143.0/config/recurse.mk:72: media/libsoundtouch/src/target-objects] Error 2(B(B
firefox-unwrapped-aarch64-darwin>  0:20.38(B make: *** Waiting for unfinished jobs....(B(B
```

during installPhase, cc @booxter
