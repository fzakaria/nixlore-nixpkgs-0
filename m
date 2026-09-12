From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/cuda: document third-party pre-built CUDA binary cache
Date: Sat, 12 Sep 2026 18:04:06 +0000
Message-ID: <561684.rc3997086932@nixpkgs.nixlore.dev>
In-Reply-To: <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
References: <561684@nixpkgs.nixlore.dev> <561684.patch.1118dbf97b72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561684#discussion_r3997086932
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -47,6 +47,27 @@ Certain CUDA capabilities are not targeted by default, including capabilities be
> [...]
> +Flox builds the [release-cuda jobset](https://github.com/nixos/nixpkgs/blob/master/pkgs/top-level/release-cuda.nix) and pushes the store paths to its public binary cache.
> +
> +| | |
> +| --- | --- |
> +| Cache URL | `https://cache.flox.dev` |
> +| Public Key | `flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs=` |
> +
> +Which store paths are available in the cache depends on which Nixpkgs revisions Flox builds against. Flox currently evaluates and builds CUDA packages against revisions from its own Nixpkgs fork at `https://github.com/flox/nixpkgs`. This repo tracks the upstream `nixos-unstable` branch across four Flox-maintained branches (`unstable`, `staging`, `stable`, and `lts`). These branch names describe _Flox’s_ Nixpkgs update schedules, _not_ the stability of the software they reference. In general Flox’s `unstable` branch tracks upstream `nixos-unstable` most closely, sampling and updating on a daily schedule.

```suggestion
Flox evaluates and builds CUDA packages against revisions from its own Nixpkgs fork at `https://github.com/flox/nixpkgs`, which tracks the upstream `nixos-unstable` branch across four Flox-maintained branches (`unstable`, `staging`, `stable`, and `lts`). These branch names describe _Flox’s_ Nixpkgs update schedules, _not_ the stability of the software they reference. In general Flox’s `unstable` branch tracks upstream `nixos-unstable` most closely, sampling and updating on a daily schedule.
```
