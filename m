From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scx.rustcheds: 1.1.2 -> 1.1.4
Date: Sat, 17 Oct 2026 11:45:51 +0000
Message-ID: <574970.c6233502827@nixpkgs.nixlore.dev>
In-Reply-To: <574970@nixpkgs.nixlore.dev>
References: <574970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574970#issuecomment-6233502827
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i will get to testing it once i am back home some time this evening.

On 16 October 2026 22:31:28 CEST, Gliczy ***@***.***> wrote:
>Diff: https://github.com/sched-ext/scx/compare/v1.1.2...v1.1.4
>Changelog: https://github.com/sched-ext/scx/releases/tag/v1.1.4
>
>scx_lavd had a regression in 1.1.3 (https://github.com/NixOS/nixpkgs/issues/555996) which should be fixed in 1.1.4, @zimward could you test and confirm if that's the case?
>
>
>## Things done
>
>
>
>- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
>- [x] Follows the [automation/AI policy].
>- Built on platform:
>  - [x] x86_64-linux
>  - [ ] aarch64-linux
>  - [ ] aarch64-darwin
>- Tested, as applicable:
>  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
>  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
>  - [ ] [Package tests] at `passthru.tests`.
>  - [ ] [NixOS tests] in [nixos/tests].
>  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
>- Nixpkgs Release Notes
>  - [ ] Package update: when the change is major or breaking.
>- NixOS Release Notes
>  - [ ] Module addition: when adding a new NixOS module.
>  - [ ] Module update: when the change is significant.
>
>[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
>[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
>[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
>
>[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
>[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
>[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
>[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
>[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
>[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
>[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
>
>You can view, comment on, or merge this pull request online at:
>
>  https://github.com/NixOS/nixpkgs/pull/574970
>
>-- Commit Summary --
>
>  * scx.rustcheds: 1.1.2 -> 1.1.4
>
>-- File Changes --
>
>    M pkgs/os-specific/linux/scx/scx_rustscheds.nix (19)
>
>-- Patch Links --
>
>https://github.com/NixOS/nixpkgs/pull/574970.patch
>https://github.com/NixOS/nixpkgs/pull/574970.diff
>
>--
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/574970
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
