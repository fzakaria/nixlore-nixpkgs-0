From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATE: add the package request stub
Date: Fri, 29 Aug 2025 13:15:19 +0000
Message-ID: <434609.rc2310137026@nixpkgs.nixlore.dev>
In-Reply-To: <434609.rc2304852418@nixpkgs.nixlore.dev>
References: <434609@nixpkgs.nixlore.dev> <434609.rc2304852418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434609#discussion_r2310137026
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/10_package_request.yml b/.github/ISSUE_TEMPLATE/10_package_request.yml
> @@ -0,0 +1,31 @@
> [...]
> +              <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/logo/nixos.svg">
> +              <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/logo/nixos-white.svg">
> +              https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/logo/nixos.svg
> +            </picture>
> +           <https://nixos.org>
> +
> +
> +        Thank you for your interest in packaging new software in Nixpkgs. Unfortunately, in order to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer using package requests to coordinate new package additions**.

I kept @MattSturgeon's suggestion of `Unfortunately, to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer using package requests**.`

Personally I'm not a fan of "package requests **Issues**", it seems redundant. Can we just be blunt and say `Thank you for your interest in packaging new software in Nixpkgs. Unfortunately, **Nixpkgs does not accept package requests**.`?
