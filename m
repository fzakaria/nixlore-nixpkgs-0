From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Wed, 15 Oct 2025 09:22:23 +0000
Message-ID: <445213.c3405427822@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3405427822
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now marked packages as broken.

The following two packages fail to build, but I didn't mark them as broken, because we didn't ping maintainers in time:
- [ ] [[🐧❌]](https://hydra.nixos.org/build/310117246) [haskellPackages.proto3-suite](https://hydra.nixos.org/eval/1819351?filter=haskellPackages.proto3-suite) @alexfmpe
- [ ] [[🐧❌]](https://hydra.nixos.org/build/310117271) [tamarin-prover](https://hydra.nixos.org/eval/1819351?filter=tamarin-prover) @thoughtpolice

@alexfmpe @thoughtpolice you'll want to look into fixing your packages on `staging`.

For the two HLS builds for 9.6.7 and 9.8.4: I am hoping they will build fine on staging-next, when everything is rebuild anyway. If not, we need to look into that later.

Packages marked as broken
- SyntaxMacros # failure in job https://hydra.nixos.org/build/309811610 at 2025-10-15
  - aes-gcm # failure in job https://hydra.nixos.org/build/309811668 at 2025-10-15
  - alpha # failure in job https://hydra.nixos.org/build/309811728 at 2025-10-15
  - amazonka-appconfigdata # failure in job https://hydra.nixos.org/build/309811755 at 2025-10-15
  - bindings-nettle # failure in job https://hydra.nixos.org/build/309812334 at 2025-10-15
  - calamity # failure in job https://hydra.nixos.org/build/309812724 at 2025-10-15
  - circuit-notation # failure in job https://hydra.nixos.org/build/309812708 at 2025-10-15
  - clash-lib # failure in job https://hydra.nixos.org/build/309812683 at 2025-10-15
  - clod # failure in job https://hydra.nixos.org/build/309812703 at 2025-10-15
  - convert-annotation # failure in job https://hydra.nixos.org/build/310117221 at 2025-10-15
  - dahdit # failure in job https://hydra.nixos.org/build/309813014 at 2025-10-15
  - data-foldapp # failure in job https://hydra.nixos.org/build/309813054 at 2025-10-15
  - data-list-zigzag # failure in job https://hydra.nixos.org/build/309813043 at 2025-10-15
  - derive-topdown # failure in job https://hydra.nixos.org/build/309813202 at 2025-10-15
  - engineering-units # failure in job https://hydra.nixos.org/build/309813391 at 2025-10-15
  - fastparser # failure in job https://hydra.nixos.org/build/309813509 at 2025-10-15
  - fxpak # failure in job https://hydra.nixos.org/build/309813706 at 2025-10-15
  - gmap # failure in job https://hydra.nixos.org/build/309814029 at 2025-10-15
  - haxl-amazonka # failure in job https://hydra.nixos.org/build/310117233 at 2025-10-15
  - haxl-facebook # failure in job https://hydra.nixos.org/build/310117231 at 2025-10-15
  - hbcd # failure in job https://hydra.nixos.org/build/309814355 at 2025-10-15
  - hgettext # failure in job https://hydra.nixos.org/build/309814473 at 2025-10-15
  - hint-nix # failure in job https://hydra.nixos.org/build/309814463 at 2025-10-15
  - ice40-prim # failure in job https://hydra.nixos.org/build/309814812 at 2025-10-15
  - json-rpc # failure in job https://hydra.nixos.org/build/309815009 at 2025-10-15
  - langchain-hs # failure in job https://hydra.nixos.org/build/309815178 at 2025-10-15
  - locators # failure in job https://hydra.nixos.org/build/309815296 at 2025-10-15
  - ltext # failure in job https://hydra.nixos.org/build/309815332 at 2025-10-15
  - monad-abort-fd # failure in job https://hydra.nixos.org/build/309815545 at 2025-10-15
  - murder # failure in job https://hydra.nixos.org/build/309815678 at 2025-10-15
  - nbparts # failure in job https://hydra.nixos.org/build/309815729 at 2025-10-15
  - ollama-holes-plugin # failure in job https://hydra.nixos.org/build/309815905 at 2025-10-15
  - reform-blaze # failure in job https://hydra.nixos.org/build/309816655 at 2025-10-15
  - robin-hood-profit # failure in job https://hydra.nixos.org/build/309816727 at 2025-10-15
  - roboservant # failure in job https://hydra.nixos.org/build/309816799 at 2025-10-15
  - sasha # failure in job https://hydra.nixos.org/build/309816856 at 2025-10-15
  - snappy # failure in job https://hydra.nixos.org/build/309817105 at 2025-10-15
  - sqlite-easy # failure in job https://hydra.nixos.org/build/309817187 at 2025-10-15
  - streamly-filepath # failure in job https://hydra.nixos.org/build/309817285 at 2025-10-15
  - telegram-bot-simple # failure in job https://hydra.nixos.org/build/309817498 at 2025-10-15
  - timeout-snooze # failure in job https://hydra.nixos.org/build/309817674 at 2025-10-15
  - typed-gui # failure in job https://hydra.nixos.org/build/309817848 at 2025-10-15
  - warp-tls-simple # failure in job https://hydra.nixos.org/build/309818122 at 2025-10-15
  - winio # failure in job https://hydra.nixos.org/build/309818237 at 2025-10-15
  - yabi # failure in job https://hydra.nixos.org/build/309818284 at 2025-10-15
