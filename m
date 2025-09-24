From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 24 Sep 2025 02:09:25 +0000
Message-ID: <445668.c3326185492@nixpkgs.nixlore.dev>
In-Reply-To: <445668@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#issuecomment-3326185492
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux: all good
darwin: oops stdenv rebuild

```diff
- /nix/store/s8a14scnv3pryics9c88i50q92ybilvq-clang-wrapper-21.1.1.drv:{out}
+ /nix/store/als7gpcr1iszsvpmh5fjx6zb7nibbikb-clang-wrapper-21.1.1.drv:{out}
• The builders do not match
    - /nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
    + /nix/store/linnqbx1p7f1wfc4qi96kcifnwa0b97s-bash-5.3p3/bin/bash
• The input derivation named `apple-sdk-11.3` differs
  - /nix/store/6823hji7rfnjk1188ys6fzsrk6fj6vpk-apple-sdk-11.3.drv:{out}
  + /nix/store/p4vcq7sya799apnnxnafk34z3dwm60xm-apple-sdk-11.3.drv:{out}
  • The builders do not match
      - /nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
      + /nix/store/linnqbx1p7f1wfc4qi96kcifnwa0b97s-bash-5.3p3/bin/bash
  • The input derivation named `CoreSymbolication-0-unstable-2018-06-17` differs
    - /nix/store/5bngcwc1mgqvr32l3ngf6rpzqfi0bhgz-CoreSymbolication-0-unstable-2018-06-17.drv:{out}
    + /nix/store/1c608hy0ivpi63jgyisv4apprw4s8fqp-CoreSymbolication-0-unstable-2018-06-17.drv:{out}
    • The builders do not match
        - /nix/store/xhsnsmvh1ka5mxszd1psxq36vaanb8jy-bash-5.3p3/bin/bash
        + /nix/store/linnqbx1p7f1wfc4qi96kcifnwa0b97s-bash-5.3p3/bin/bash
    • The input derivation named `bash-5.3p3` differs
      - /nix/store/qmsjcc3pklj88mx6ikg9l1yn8v317597-bash-5.3p3.drv:{out}
      + /nix/store/6ym0a08dj88s8j6rlll1waqv0xrd1m0w-bash-5.3p3.drv:{out}
      • The input derivation named `bootstrap-stage2-clang-wrapper-21.1.1` differs
        - /nix/store/w93giv1a2q81ydwlmygzswhb3afwhzgq-bootstrap-stage2-clang-wrapper-21.1.1.drv:{out}
        + /nix/store/423ddx7a6ipq3wx3a6i1fv7wc10lc1fv-bootstrap-stage2-clang-wrapper-21.1.1.drv:{out}
        • The input derivation named `compiler-rt-libc-21.1.1` differs
          - /nix/store/96mrz0z9k7n8kgnbkixs50pym1jnlp23-compiler-rt-libc-21.1.1.drv:{dev,out}
          + /nix/store/2g4y0ahb4hg2ahzsbgy6a914n8b9imsh-compiler-rt-libc-21.1.1.drv:{dev,out}
          • The input derivation named `bootstrap-stage-xclang-stdenv-darwin` differs
            - /nix/store/fs7l66x23l84qpzsh5jlvxk4wx53d9zl-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
            + /nix/store/3755q34jwd8099clnjgi72sv68lchyn2-bootstrap-stage-xclang-stdenv-darwin.drv:{out}
            • The input derivation named `clang-wrapper-21.1.1` differs
              - /nix/store/gm4ipb0xrk7r4v0mvnml7wf6q9a3rqy9-clang-wrapper-21.1.1.drv:{out}
              + /nix/store/148wya5xnmcbx6byvfc93fdwzp8vcd6g-clang-wrapper-21.1.1.drv:{out}
              • The set of input derivation names do not match:
                  - libcxx-19.1.2+apple-sdk-15.5
                  + libcxx-21.1.1
              • The environments do not match:
                  depsTargetTargetPropagated=''
                  /nix/store/8f834dcac4msj5wiqipb7j94b2pk1d78-libcxx-19.1.2+apple-sdk-15.5/nix/store/kgg9k4sprb81idr8bc46wblmc9l4hy2i-libcxx-21.1.1-dev /nix/store/73i5cccnr4jw67ksj26lm5p2nxr1x2zx-compiler-rt-21.1.1-dev
              ''
```
