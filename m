From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 14:11:59 +0000
Message-ID: <431688.rc2260464329@nixpkgs.nixlore.dev>
In-Reply-To: <431688.patch.6857dc8712c3@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.patch.6857dc8712c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2260464329
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -187,6 +187,26 @@ To add a package to Nixpkgs:
> [...]
> +
> +| Message                                                                  | Automatic Builds                                           |
> +|--------------------------------------------------------------------------|------------------------------------------------------------|
> +| `vim: 1.0.0 -> 2.0.0`                                                    | `vim`                                                      |
> +| `vagrant: Fix dependencies for version 2.0.2`                            | `vagrant`                                                  |
> +| `python312Packages.requests,python313Packages.requests: 1.0.0 -> 2.0.0`  | `python312Packages.requests`, `python313Packages.requests` |
> +| `python3{9,10}Packages.requests: 1.0.0 -> 2.0.0`                         | `python39Packages.requests`, `python310Packages.requests`  |
> +| `python3.pkgs.numpy: disable a failing test`                             | `python3.pkgs.numpy == python3Packages.numpy`              |

That last line is more confusing than helpful, at least for me. Especially the Automatic Builds column.

I'd just leave it out. This is only relevant for those who know ofborg already and remember there was once a problem with that. But the target audience here is mostly *new* users, and those details don't matter for them.
