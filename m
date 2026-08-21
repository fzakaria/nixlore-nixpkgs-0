From: "sorz" <sorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.8 -> 4.7.2
Date: Fri, 21 Aug 2026 18:11:07 +0000
Message-ID: <554800.c5373554278@nixpkgs.nixlore.dev>
In-Reply-To: <554800@nixpkgs.nixlore.dev>
References: <554800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554800#issuecomment-5373554278
X-GitHub-Login: sorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 552623` Commit: `8191a53815af4e26429df7bcfab71ae9708c6285`
> ### `aarch64-linux`
> ✅ 1 package built:

Wrong PR number? `nixpkgs-review pr 554800` failed on my machine.

Error logs
```
error: Cannot build '/nix/store/ii8a3pw5p59dnz6ya5s8cr6336yh3cqx-mastodon-modules-4.7.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/0cpm81zi3ylys8cm2zbmszzap3ayrjqq-mastodon-modules-4.7.0
       Last 25 log lines:
       > ➤ YN0000: ┌ Fetch step
       > ➤ YN0001: │ Error: typescript@patch:@typescript/typescript6@npm%3A6.0.2#optional!builtin<compat/typescript>::version=6.0.2&hash=5786d5: ENOENT: no such file or directory, lstat '/node_modules/typescript/lib/_tsc.js'
       >     at Bc (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:4:1321)
       >     at Object.vje (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:4:1589)
       >     at ps.lstatSync (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:148:205052)
       >     at ps.lstatPromise (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:148:204825)
       >     at bn.lstatPromise (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:9:2311)
       >     at k1 (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:718:9044)
       >     at mL (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:720:224)
       >     at rP.patchPackage (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:724:2073)
       >     at async S (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:197:1641)
       >     at async x (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:197:1981)
       > ➤ YN0001: │ Error: typescript@patch:typescript@npm%3A7.0.2#optional!builtin<compat/typescript>::version=7.0.2&hash=5786d5: ENOENT: no such file or directory, lstat '/node_modules/typescript/lib/_tsc.js'
       >     at Bc (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:4:1321)
       >     at Object.vje (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:4:1589)
       >     at ps.lstatSync (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:148:205052)
       >     at ps.lstatPromise (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:148:204825)
       >     at bn.lstatPromise (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:9:2311)
       >     at k1 (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:718:9044)
       >     at mL (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:720:224)
       >     at rP.patchPackage (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:724:2073)
       >     at async S (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:197:1641)
       >     at async x (/nix/store/wsbg2zr9l7f8sbh1f91x5zv22259f4gb-yarn-berry-offline-4.14.1/bin/yarn:197:1981)
       > ➤ YN0000: └ Completed in 1s 186ms
       > ➤ YN0000: · Failed with errors in 1s 427ms
       For full logs, run:
         nix log /nix/store/ii8a3pw5p59dnz6ya5s8cr6336yh3cqx-mastodon-modules-4.7.0.drv
error: Cannot build '/nix/store/vwgrhhn71jnmw1gjgnpr18m7qwiyiv6f-mastodon-4.7.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/crw3g1kngmi2ggjcdla2gx6daa15js7i-mastodon-4.7.0
error: Cannot build '/nix/store/py8vzn1rkjmk4j3w0150zmzsm4j0n07d-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w9mhwfh0vmay2hr0wxswhvpdv242x6za-review-shell

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/554800
--------- Report for 'x86_64-linux' ---------
1 package blacklisted:
tests.nixos-functions.nixos-test

1 package failed to build:
mastodon

1 package built:
nixpkgs-manual
```
