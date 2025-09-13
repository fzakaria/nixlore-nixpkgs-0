From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add a way to compile integration tests using CARGO_BIN_EXE_<name>
Date: Sat, 13 Sep 2025 21:27:57 +0000
Message-ID: <428140.c3288865772@nixpkgs.nixlore.dev>
In-Reply-To: <428140@nixpkgs.nixlore.dev>
References: <428140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428140#issuecomment-3288865772
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You realise you need to check that your commit works before you merge it, right?

> when _compiling_ integration tests, cargo exports the following variable: CARGO_BIN_EXE_ — The absolute path to a binary target’s executable. This is only set when building an integration test or benchmark. This may be used with the env macro to find the executable to run for testing purposes. The is the name of the binary target, exactly as-is. For example, CARGO_BIN_EXE_my-program for a binary named my-program. Binaries are automatically built when the test is built, unless the binary has required features that are not enabled.
> 
> (excerpt of the documentation)
> 
> so buildRustCrate in buildTests mode must take as argument the crate built in normal mode, so that it may point to it.
> 
> companion crate2nix change: [nix-community/crate2nix#398](https://github.com/nix-community/crate2nix/pull/398)
> ## Things done
> 
>     * Built on platform:
>       
>       * [ ]  x86_64-linux
>       * [ ]  aarch64-linux
>       * [ ]  x86_64-darwin
>       * [ ]  aarch64-darwin
> 
>     * Tested, as applicable:
>       
>       * [ ]  [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
>       * [ ]  [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
>       * [ ]  Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
> 
>     * [ ]  Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
> 
>     * [ ]  Tested basic functionality of all binary files, usually in `./result/bin/`.
> 
>     * Nixpkgs Release Notes
>       
>       * [ ]  Package update: when the change is major or breaking.
> 
>     * NixOS Release Notes
>       
>       * [ ]  Module addition: when adding a new NixOS module.
>       * [ ]  Module update: when the change is significant.
> 
>     * [ ]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
> 
> 
> Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).

You haven't ticked anything at all, and this pull request has been lying around here since 24 July. So is this just a draft? What still needs to be changed? What is your goal with this?
