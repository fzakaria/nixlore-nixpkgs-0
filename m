From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersions.stable: nix_2_28 -> nix_2_31
Date: Mon, 08 Sep 2025 12:08:10 +0000
Message-ID: <440681.c3265991339@nixpkgs.nixlore.dev>
In-Reply-To: <440681@nixpkgs.nixlore.dev>
References: <440681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440681#issuecomment-3265991339
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded my macOS system to Nix 2.31.1 to produce the above build results. Nothing looks out of place. `nixStatic` should be marked broken on macOS.

`haskellPackages.cabal2nix-unstable` fails due to this message:

```
error: output '/nix/store/qv4k9v1vq4bab014xr8rk4psfypwrd6q-cabal2nix-unstable-2025-06-14' is not allowed to refer to the following paths:
         /nix/store/mv04730222h0l6x9lwjmz29ai3j9lmc8-ghc-9.8.4
```

I don't believe this has to do with Nix 2.31 ...
