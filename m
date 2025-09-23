From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Tue, 23 Sep 2025 10:03:26 +0000
Message-ID: <444973.rc2371793660@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2371793660
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -495,6 +495,26 @@ In order to help the decision, CI automatically assigns [`rebuild` labels](https
> [...]
> +[test-driver-rebuild]: #changes-rebuilding-all-tests
> +
> +Changes causing a rebuild of all NixOS tests get a special [`10.rebuild-all-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-all-nixos-tests) label.
> +These changes pose a significant impact on the build infrastructure.
> +
> +Hence, these PRs should either target a `staging`-branch or `batch-with-kernel-updates`, provided one of following conditions applies:
> +
> +* The label `10.rebuild-all-nixos-tests` is set, or

```suggestion
* The label `10.rebuild-nixos-tests` is set, or
```
