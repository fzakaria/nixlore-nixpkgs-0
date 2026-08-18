From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Tue, 18 Aug 2026 01:32:16 +0000
Message-ID: <550073.c5322318719@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#issuecomment-5322318719
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*sigh*, I can't print the derivation from ofborg to see why it finds a different `hash` for the `bonfire-social.xla.deps` fixed-output derivation
```
       … while calling the 'readFile' builtin
         at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-core/pkgs/by-name/bo/bonfire/generic.nix:190:22:
          189|           # with makemake's and hope to understand why the FOD mismatches.
          190|           lib.trace (lib.readFile drv.drvPath) drv;
             |                      ^
          191|

       error: access to absolute path '/nix/store/qa4i02bliacfq4c38kp94vcxpppd87ww-xla-0.10.0.drv' is forbidden in restricted mode
```
