From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: cleanup
Date: Fri, 14 Nov 2025 23:26:26 +0000
Message-ID: <461197.c3535033893@nixpkgs.nixlore.dev>
In-Reply-To: <461197@nixpkgs.nixlore.dev>
References: <461197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461197#issuecomment-3535033893
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, this moves stuff around and introduces an extra fixpoint... I mean this is fine, this doesn't make anything any worse, but it's not a "cleanup" either?

I'm commenting because we've been merging a lot of changes of this sort lately, in cudaPackages

On November 13, 2025 10:25:01 AM UTC, "Gaétan Lepage" ***@***.***> wrote:
>&lt;!--
>^ Please summarise the changes you have done and explain why they are necessary here ^
>
>For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
>For new packages please briefly describe the package or provide a link to its homepage.
>--&gt;
>
>## Things done
>
>Diff: https://github.com/facebookresearch/faiss/compare/v1.12.0...v1.13.0
>Changelog: https://github.com/facebookresearch/faiss/blob/v1.13.0/CHANGELOG.md
>
>cc @SomeoneSerge
>
>- Built on platform:
>  - [ ] x86_64-linux
>  - [ ] aarch64-linux
>  - [ ] x86_64-darwin
>  - [ ] aarch64-darwin
>- Tested, as applicable:
>  - [ ] [NixOS tests] in [nixos/tests].
>  - [ ] [Package tests] at `passthru.tests`.
>  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and &quot;core&quot; functionality.
>- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
>- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
>- Nixpkgs Release Notes
>  - [ ] Package update: when the change is major or breaking.
>- NixOS Release Notes
>  - [ ] Module addition: when adding a new NixOS module.
>  - [ ] Module update: when the change is significant.
>- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
>
>[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
>[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
>[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
>
>[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
>[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
>[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
>[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
>[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
>[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
>
>---
>
>Add a :+1: [reaction] to [pull requests you find important].
>
>[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
>[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
>
>You can view, comment on, or merge this pull request online at:
>
>  https://github.com/NixOS/nixpkgs/pull/461197
>
>-- Commit Summary --
>
>  * faiss: 1.12.0 -&gt; 1.13.0
>
>-- File Changes --
>
>    M pkgs/by-name/fa/faiss/package.nix (16)
>
>-- Patch Links --
>
>https://github.com/NixOS/nixpkgs/pull/461197.patch
>https://github.com/NixOS/nixpkgs/pull/461197.diff
>
