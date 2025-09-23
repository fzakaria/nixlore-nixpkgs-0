From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Tue, 23 Sep 2025 10:02:54 +0000
Message-ID: <444973.rc2371792398@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2371792398
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -495,6 +495,26 @@ In order to help the decision, CI automatically assigns [`rebuild` labels](https
> [...]
>  
> +Please note that changes to the Linux kernel are an exception to this rule.
> +These PRs go to `batch-with-kernel-updates`, see [the next section for more context](#changes-rebuilding-all-tests).
> +
> +### Changes rebuilding all NixOS tests
> +[test-driver-rebuild]: #changes-rebuilding-all-tests
> +
> +Changes causing a rebuild of all NixOS tests get a special [`10.rebuild-all-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-all-nixos-tests) label.

Uhm, you fixed that in the wrong way. The label is `10.rebuild-nixos-tests`, not `10.rebuild-all-nixos-tests`.

```suggestion
Changes causing a rebuild of all NixOS tests get a special [`10.rebuild-nixos-tests`](https://github.com/NixOS/nixpkgs/issues?q=state%3Aopen%20label%3A10.rebuild-nixos-tests) label.
```
