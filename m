From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 14:12:31 +0000
Message-ID: <431688.rc2260465646@nixpkgs.nixlore.dev>
In-Reply-To: <431688.patch.6857dc8712c3@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.patch.6857dc8712c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2260465646
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -187,6 +187,26 @@ To add a package to Nixpkgs:
> [...]
> +| `vim: 1.0.0 -> 2.0.0`                                                    | `vim`                                                      |
> +| `vagrant: Fix dependencies for version 2.0.2`                            | `vagrant`                                                  |
> +| `python312Packages.requests,python313Packages.requests: 1.0.0 -> 2.0.0`  | `python312Packages.requests`, `python313Packages.requests` |
> +| `python3{9,10}Packages.requests: 1.0.0 -> 2.0.0`                         | `python39Packages.requests`, `python310Packages.requests`  |
> +| `python3.pkgs.numpy: disable a failing test`                             | `python3.pkgs.numpy == python3Packages.numpy`              |
> +
> +When opening a PR with multiple commits, CI creates a single build job for all detected packages.
> +If multiple commits get pushed to a PR one-by-one, each detected package will get a separate build job.

```suggestion
If multiple commits get pushed to a PR one-by-one, each push will get a separate build job.
```
