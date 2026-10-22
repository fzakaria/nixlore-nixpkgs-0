From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/release{,-small}: add kernel-module-verification, systemd-nsresourced-mountfsd nixosTests
Date: Thu, 22 Oct 2026 04:54:27 +0000
Message-ID: <575864.c6333043112@nixpkgs.nixlore.dev>
In-Reply-To: <575864@nixpkgs.nixlore.dev>
References: <575864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575864#issuecomment-6333043112
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on the road and will come back, looked at the diff and sounds a good
idea to me. Consider this an approval.

Thanks!

--

Ryan Lahfa

Le jeu. 22 oct. 2026, 13:18, zowoq ***@***.***> a écrit :

> cc @emilazy <https://github.com/emilazy> @RaitoBezarius
> <https://github.com/RaitoBezarius> @vcunat <https://github.com/vcunat>
> @NixOS/linux-kernel <https://github.com/orgs/NixOS/teams/linux-kernel>
> Things done
>
>    - Fits CONTRIBUTING.md
>    <https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md>,
>    pkgs/README.md
>    <https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md>,
>    maintainers/README.md
>    <https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md>
>    and other READMEs.
>    - Follows the automation/AI policy
>    <https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy>
>    .
>    - Built on platform:
>       - x86_64-linux
>       - aarch64-linux
>       - aarch64-darwin
>    - Tested, as applicable:
>       - Basic functionality of all binary files, usually in ./result/bin/.
>       - Ran nixpkgs-review on this PR. See nixpkgs-review usage
>       <https://github.com/Mic92/nixpkgs-review#usage>.
>       - Package tests
>       <https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests>
>       at passthru.tests.
>       - NixOS tests
>       <https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests>
>       in nixos/tests
>       <https://github.com/NixOS/nixpkgs/blob/master/nixos/tests>.
>       - Tests in lib/tests
>       <https://github.com/NixOS/nixpkgs/blob/master/lib/tests> or
>       pkgs/test <https://github.com/NixOS/nixpkgs/blob/master/pkgs/test>
>       for functions and "core" functionality.
>    - Nixpkgs Release Notes
>       - Package update: when the change is major or breaking.
>    - NixOS Release Notes
>       - Module addition: when adding a new NixOS module.
>       - Module update: when the change is significant.
>
> ------------------------------
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/575864
> Commit Summary
>
>    - 140180c
>    <https://github.com/NixOS/nixpkgs/pull/575864/commits/140180c395b07d79f96ee75d91b822e3a1282c2e>
>    nixos/tests/kernel-module-verification-latest: rename
>    - 3272c33
>    <https://github.com/NixOS/nixpkgs/pull/575864/commits/3272c33aec305db12942cf70174429bfba5e69ea>
>    nixos/tests/systemd-nsresourced-mountfsd: support latest kernel
>    - 3807623
>    <https://github.com/NixOS/nixpkgs/pull/575864/commits/3807623f2672f7e474ed16459d7200e8a8002f57>
>    nixos/release{,-small}: add kernel-module-verification nixosTests
>    - 6ba07cc
>    <https://github.com/NixOS/nixpkgs/pull/575864/commits/6ba07ccfa06f2649f8736be53122f9631f14c75c>
>    nixos/release{,-small}: add systemd-nsresourced-mountfsd nixosTests
>
> File Changes
>
> (4 files <https://github.com/NixOS/nixpkgs/pull/575864/files>)
>
>    - *M* nixos/release-combined.nix
>    <https://github.com/NixOS/nixpkgs/pull/575864/files#diff-6abe967baaddb071522f596f3be6f10722c66a8d320ea9005288cb13252d0ea0>
>    (4)
>    - *M* nixos/release-small.nix
>    <https://github.com/NixOS/nixpkgs/pull/575864/files#diff-1d832a32327888d6ac1bbe7a656a78f09a984ed18c220e1c6d493fd45b865422>
>    (8)
>    - *M* nixos/tests/all-tests.nix
>    <https://github.com/NixOS/nixpkgs/pull/575864/files#diff-307c155c790abf7b54b5dec19dc230c6d692c6dca0604760d8389c7aed543c10>
>    (12)
>    - *M* nixos/tests/systemd-nsresourced-mountfsd.nix
>    <https://github.com/NixOS/nixpkgs/pull/575864/files#diff-40fbe3797b4106073fbba54809a4347fcc92620bf9dd367a6b69825b29555fcc>
>    (4)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/575864.patch
>    - https://github.com/NixOS/nixpkgs/pull/575864.diff
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/575864?email_source=notifications&email_token=AACMZRBAQLOOTECATTUPSKL5VGDBLA5CNFSNUABEM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UF42DSMJXGI4DAMBWGCTHEZLBONXW5J3NMVXHI2LPN2SWK5TFNZ2KYZTPN52GK4S7MNWGSY3L>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRDLAWUZPTEUYBAR3Y35VGDBLAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GU4TCOJVGIZDOMBWUF3AE>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
