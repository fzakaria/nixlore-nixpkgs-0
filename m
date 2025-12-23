From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.saxpy: passthru.gpuCheck -> passthru.tests.runOnGpu.gpuCheck
Date: Tue, 23 Dec 2025 12:49:04 +0000
Message-ID: <472663.c3686532305@nixpkgs.nixlore.dev>
In-Reply-To: <472663@nixpkgs.nixlore.dev>
References: <472663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472663#issuecomment-3686532305
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it is under passthru?

On December 20, 2025 10:30:40 AM UTC, "Gaétan Lepage" ***@***.***> wrote:
>&lt;!--
>^ Please summarise the changes you have done and explain why they are necessary here ^
>
>For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
>For new packages please briefly describe the package or provide a link to its homepage.
>--&gt;
>
>## Things done
>
>Context: I&#39;m working on the hydra jobset that will automatically collect all `gpuCheck`s instances in nixpkgs.
>It would be better to enforce the following structure:
>```
>[&lt;packageSet&gt;.]&lt;packageName&gt;.passthru.tests.&lt;testName&gt;.gpuCheck
>```
>
>In some cases, `&lt;testName&gt;` is the &quot;tester&quot; derivation, but it can also be a simple attrs with a `gpuCheck` attribute.
>
>cc @nixos/cuda-maintainers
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
>  https://github.com/NixOS/nixpkgs/pull/472663
>
>-- Commit Summary --
>
>  * cudaPackages.saxpy: passthru.gpuCheck -&gt; passthru.tests.runOnGpu.gpuCheck
>
>-- File Changes --
>
>    M pkgs/development/cuda-modules/packages/saxpy/package.nix (2)
>
>-- Patch Links --
>
>https://github.com/NixOS/nixpkgs/pull/472663.patch
>https://github.com/NixOS/nixpkgs/pull/472663.diff
>
