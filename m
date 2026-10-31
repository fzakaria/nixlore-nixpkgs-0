From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluxcd: 2.9.6 -> 2.10.0, update maintainers, rec to finalAttrs, fix update script
Date: Sat, 31 Oct 2026 10:16:21 +0000
Message-ID: <581077.rc4431366942@nixpkgs.nixlore.dev>
In-Reply-To: <581077.patch.4e8b5657873e@nixpkgs.nixlore.dev>
References: <581077@nixpkgs.nixlore.dev> <581077.patch.4e8b5657873e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581077#discussion_r4431366942
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxcd/package.nix b/pkgs/by-name/fl/fluxcd/package.nix
> @@ -1,5 +1,5 @@
>  {
> -  buildGoModule,
> +  buildGo127Module,

Do we need to pin to that specific version? If yes, could you add a comment about it?
