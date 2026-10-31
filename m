From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluxcd: 2.9.6 -> 2.10.0, update maintainers, rec to finalAttrs, fix update script
Date: Sat, 31 Oct 2026 10:57:10 +0000
Message-ID: <581077.rc4431471681@nixpkgs.nixlore.dev>
In-Reply-To: <581077.rc4431366942@nixpkgs.nixlore.dev>
References: <581077@nixpkgs.nixlore.dev> <581077.rc4431366942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581077#discussion_r4431471681
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
> @@ -1,5 +1,5 @@
>  {
> -  buildGoModule,
> +  buildGo127Module,

@jlesquembre Just checked go.mod of the release. It requires go 1.27.0.  Since the nix default go is still 1.26.10, we need that for the build

When the default go version reaches 1.27.0 we can change it.
