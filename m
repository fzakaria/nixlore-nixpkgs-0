From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 14:49:05 +0000
Message-ID: <431688.rc2260566414@nixpkgs.nixlore.dev>
In-Reply-To: <431688.rc2260479439@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.rc2260479439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2260566414
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -187,6 +187,26 @@ To add a package to Nixpkgs:
> [...]
>  (using "→" instead of "->" is also accepted)
>  
> +Using the `(pkg-name):` prefix is important beyond just being a convention: it queues automatic builds by our CI which builds all packages appearing in the commits' prefixes. More sophisticated prefixes are also triggering automatic build by CI:
> +
> +| Message                                                                  | Automatic Builds                                           |
> +|--------------------------------------------------------------------------|------------------------------------------------------------|
> +| `vim: 1.0.0 -> 2.0.0`                                                    | `vim`                                                      |
> +| `vagrant: Fix dependencies for version 2.0.2`                            | `vagrant`                                                  |

Seems like it's not written down, yet. All other examples are in lowercase, though:
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
- https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions
- https://github.com/NixOS/nixpkgs/blob/master/lib/README.md#commit-conventions
- https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#commit-conventions

Not a blocker for me, though.
