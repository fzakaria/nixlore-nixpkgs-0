From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.1
Date: Wed, 22 Jul 2026 16:56:53 +0000
Message-ID: <542689.rc3632169316@nixpkgs.nixlore.dev>
In-Reply-To: <542689.rc3598532738@nixpkgs.nixlore.dev>
References: <542689@nixpkgs.nixlore.dev> <542689.rc3598532738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542689#discussion_r3632169316
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
> @@ -1,48 +1,54 @@
> [...]
> +  nim,
> +  useSystemNim ? true,
> +}:
> +buildNimPackage (finalAttrs: {
> +
> +  pname = "nimble";
> +  version = "0.24.1";
> +

Nits are discouraged in nixpkgs, at least should be marked as such. If `nixfmt` accepts it and it's not a massive readability issue there's no point in pushing on it.
