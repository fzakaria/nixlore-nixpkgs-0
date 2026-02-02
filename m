From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oauth2-proxy: 7.14.0 -> 7.14.2; add maintainer
Date: Mon, 02 Feb 2026 12:37:37 +0000
Message-ID: <486125.rc2754133868@nixpkgs.nixlore.dev>
In-Reply-To: <486125.rc2754113876@nixpkgs.nixlore.dev>
References: <486125@nixpkgs.nixlore.dev> <486125.rc2754113876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486125#discussion_r2754133868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
> @@ -1,22 +1,22 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo126Module,

We want this PR #480465 instead and we can target staging for that
