From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/opengist: init; opengist: add git to path
Date: Thu, 03 Sep 2026 08:13:14 +0000
Message-ID: <555141.c5522680737@nixpkgs.nixlore.dev>
In-Reply-To: <555141@nixpkgs.nixlore.dev>
References: <555141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555141#issuecomment-5522680737
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried following the documentation and the examples. The only thing I wasn't able to make work is nixosTests.opengist

I'm stuck with this error
```
path "/home/tomasr/devel/opengist-module/pkgs/by-name/op/opengist" does not contain a 'flake.nix', searching up
error:
       … while evaluating the attribute 'drvPath'
         at /home/tomasr/devel/opengist-module/lib/customisation.nix:416:11:
          415|         // {
          416|           drvPath =
             |           ^
          417|             assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating the option `driverConfiguration.vlans':

       … while evaluating definitions from `/nix/store/chz4x45kbzp3dls7z8x6wy704cnivx4h-source/nixos/lib/testing/driver-configuration.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Path 'nixos/modules/services/web-apps/opengist.nix' does not exist in Git repository "/home/tomasr/devel/opengist-module".
```

For now, I'm gonna keep it in a separate commit. When it will be all good, i'm gonna squash them.
