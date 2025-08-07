From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 15:59:24 +0000
Message-ID: <431688.rc2260767353@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2260766503@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2260766503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2260767353
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -187,6 +187,26 @@ To add a package to Nixpkgs:
> [...]
> +If `passthru.tests` attributes are available, these will be built as well.
> +
> +If the title of the _PR_ begins with `WIP:` or contains `[WIP]` anywhere, its packages are not built automatically.
> +Other than that, PR titles have meaning only for humans.
> +It is recommended to keep the PR title in sync with the commit title, to make it easier to find.
> +For PRs with multiple commits, the PR title should be a general summary of these commits.
> +
> +**Note**: Marking a PR as a draft does not prevent automatic builds.

see https://docs.github.com/en/get-started/writing-on-github/getting-started-with-writing-and-formatting-on-github/basic-writing-and-formatting-syntax#alerts
