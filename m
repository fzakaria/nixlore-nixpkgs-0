From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build: gnutls-3.8.10 testsuite fails on zen5
Date: Fri, 05 Sep 2025 03:17:59 +0000
Message-ID: <440279.c3256943247@nixpkgs.nixlore.dev>
In-Reply-To: <440279@nixpkgs.nixlore.dev>
References: <440279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440279#issuecomment-3256943247
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrisheib i can't reproduce
```
nix-repl> pkgs2 = import <nixpkgs> { hostPlatform = { system = "x86_64-linux"; gcc.arch = "znver5"; gcc.tune = "znver5"; }; }

nix-repl> :b pkgs2.gnutls

This derivation produced the following outputs:
  bin -> /nix/store/dwy2mpj5a6scc3382zqlgn0055l40a0f-gnutls-3.8.9-bin
  dev -> /nix/store/pqgfqi6ggyk5y2sr4gk5k7sdp6sxflqq-gnutls-3.8.9-dev
  devdoc -> /nix/store/7n9r6njd4adcc0bjdcjp2wa9i5mvpl1n-gnutls-3.8.9-devdoc
  man -> /nix/store/89ijiic0fc87haaj5d8w41kg6xvpdcf9-gnutls-3.8.9-man
  out -> /nix/store/rx94zxgw5i5sk62gyryw7r7gak6qpfp4-gnutls-3.8.9
```
