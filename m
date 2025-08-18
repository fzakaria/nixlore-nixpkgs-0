From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATE: add the package request stub
Date: Mon, 18 Aug 2025 13:15:04 +0000
Message-ID: <434609.rc2282364889@nixpkgs.nixlore.dev>
In-Reply-To: <434609.patch.f2bb8a4dfbce@nixpkgs.nixlore.dev>
References: <434609@nixpkgs.nixlore.dev> <434609.patch.f2bb8a4dfbce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434609#discussion_r2282364889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/10_package_request.yml b/.github/ISSUE_TEMPLATE/10_package_request.yml
> @@ -0,0 +1,31 @@
> [...]
> +           <https://nixos.org>
> +
> +
> +        Thank you for your interest in packaging new software in Nixpkgs. Unfortunately, in order to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer using package requests to coordinate new package additions**.
> +
> +        That said, **we encourage you to [contribute](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) this package as a Pull Request yourself** - anyone can [become a package maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)! Should you need any help during packaging, feel free to reach out on [Matrix](https://matrix.to/#/#dev:nixos.org) or [Discourse](https://discourse.nixos.org/c/dev/14). You are also welcome to open custom _Tracking_ issues if you would like the assistance of other volunteers in packaging a software ecosystem.
> +
> +        This change has the benefit of decreasing future maintainer burden on the long term, and was implemented after several contributors reached a consensus. You can read more about this on Pull Request [#391926](https://github.com/NixOS/nixpkgs/pull/391926) and Issue [#425040](https://github.com/NixOS/nixpkgs/issues/425040).

```suggestion
        This change has the benefit of decreasing future maintainer burden on the long term, and was implemented after several contributors reached a consensus. You can read more about this on Pull Request [#391926](https://www.github.com/NixOS/nixpkgs/pull/391926) and Issue [#425040](https://www.github.com/NixOS/nixpkgs/issues/425040).
```

This will avoid creating backlinks to these, reducing spam for the cases where these Issues are still created.
