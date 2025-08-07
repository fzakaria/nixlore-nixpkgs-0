From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 14:13:43 +0000
Message-ID: <431688.rc2260468843@nixpkgs.nixlore.dev>
In-Reply-To: <431688.patch.6857dc8712c3@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.patch.6857dc8712c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2260468843
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -187,6 +187,26 @@ To add a package to Nixpkgs:
> [...]
> +| `python3.pkgs.numpy: disable a failing test`                             | `python3.pkgs.numpy == python3Packages.numpy`              |
> +
> +When opening a PR with multiple commits, CI creates a single build job for all detected packages.
> +If multiple commits get pushed to a PR one-by-one, each detected package will get a separate build job.
> +
> +If the title of the _PR_ begins with `WIP:` or contains `[WIP]` anywhere, its packages are not built automatically.
> +Other then that, PR titles have meaning only for humans.
> +It is recommended however to keep the PR title in sync with the commit title, to make it easier for humans to find it.

```suggestion
It is recommended to keep the PR title in sync with the commit title, to make it easier to find.
```
