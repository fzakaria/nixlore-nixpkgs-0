From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATE: add the package request stub
Date: Fri, 29 Aug 2025 13:49:05 +0000
Message-ID: <434609.rc2310214693@nixpkgs.nixlore.dev>
In-Reply-To: <434609.rc2310205184@nixpkgs.nixlore.dev>
References: <434609@nixpkgs.nixlore.dev> <434609.rc2310205184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434609#discussion_r2310214693
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/10_package_request.yml b/.github/ISSUE_TEMPLATE/10_package_request.yml
> @@ -0,0 +1,41 @@
> [...]
> +           <https://nixos.org>
> +
> +
> +        Thank you for your interest in packaging new software in Nixpkgs.
> +        Unfortunately, to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer using package requests**.
> +
> +        As a [volunteer community][community], we are always open to new contributors.
> +        If you wish to see this package in Nixpkgs, **we encourage you to [contribute] this package yourself, via a Pull Request**.

Alternative for the "this package" vs "it":

```suggestion
        Unfortunately, to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer accepting package requests via Issue**.

        As a [volunteer community][community], we are always open to new contributors.
        If you wish to see it in Nixpkgs, **we encourage you to [contribute] this package yourself, via Pull Request**.
```

Keeps the emphasized part self-contained this way.
