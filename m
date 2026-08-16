From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:45:00 +0000
Message-ID: <490985.rc3792669060@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.9db26570d9e4@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.9db26570d9e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792669060
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    in
> +    {
> +      inherit
> +        hash
> +        name
> +        ;
> +
> +      # Every single published Traefik plugin starts its version string with 'v'.

I vaguely recall reading a comment somewhere regarding this - I can't remember what it was exactly, but it was something along the lines of "don't assume it always starts with `v`, or at least make sure that if it doesn't the fetcher can still be made to work somehow
