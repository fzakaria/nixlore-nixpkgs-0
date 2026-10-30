From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actionlint: switch to maintained fork, 1.7.12 -> 1.17.0, add maintainer
Date: Fri, 30 Oct 2026 00:15:48 +0000
Message-ID: <580257.rc4419226634@nixpkgs.nixlore.dev>
In-Reply-To: <580257.rc4412497453@nixpkgs.nixlore.dev>
References: <580257@nixpkgs.nixlore.dev> <580257.rc4412497453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580257#discussion_r4419226634
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
> @@ -45,15 +47,15 @@ buildGoModule (finalAttrs: {
> [...]
>    ];
>  
>    meta = {
> -    homepage = "https://rhysd.github.io/actionlint/";
> +    homepage = "https://actionlint.kjanat.dev/";
>      description = "Static checker for GitHub Actions workflow files";
> -    changelog = "https://github.com/rhysd/actionlint/raw/v${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/kjanat/actionlint/blob/HEAD/CHANGELOG.md";

Implemented in b76aa5f1ff660f512ba30d62e9193dca20c24f38.
