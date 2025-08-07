From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 14:57:01 +0000
Message-ID: <431688.rc2260590753@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2260584158@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2260584158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2260590753
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -187,6 +187,26 @@ To add a package to Nixpkgs:
> [...]
> +|--------------------------------------------------------------------------|------------------------------------------------------------|
> +| `vim: 1.0.0 -> 2.0.0`                                                    | `vim`                                                      |
> +| `vagrant: fix dependencies for version 2.0.2`                            | `vagrant`                                                  |
> +| `python3{9,10}Packages.requests: 1.0.0 -> 2.0.0`                         | `python39Packages.requests`, `python310Packages.requests`  |
> +| `python312.pkgs.numpy,python313.pkgs.scipy: fix build`                   | `python312.pkgs.numpy` , `python313.pkgs.scipy`            |
> +
> +When opening a PR with multiple commits, CI creates a single build job for all detected packages.
> +If `passthru.tests` attributes are available to each of those packages, these will be built as well.

I agree.
