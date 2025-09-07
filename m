From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/irqbalance: add nixos test
Date: Sun, 07 Sep 2025 15:47:54 +0000
Message-ID: <440903.r3194499519@nixpkgs.nixlore.dev>
In-Reply-To: <440903@nixpkgs.nixlore.dev>
References: <440903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440903#pullrequestreview-3194499519
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting following warning when I ran `nix-build -A nixosTests.irqbalance`:

```
trace: evaluation warning: getExe: Package "irqbalance-1.9.4-unstable-2025-06-10" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
```

Otherwise, the test output looks fine to me.
