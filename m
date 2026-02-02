From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oauth2-proxy: 7.14.0 -> 7.14.2; add maintainer
Date: Mon, 02 Feb 2026 12:43:26 +0000
Message-ID: <486125.rc2754155156@nixpkgs.nixlore.dev>
In-Reply-To: <486125.rc2754113876@nixpkgs.nixlore.dev>
References: <486125@nixpkgs.nixlore.dev> <486125.rc2754113876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486125#discussion_r2754155156
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
> @@ -1,22 +1,22 @@
>  {
>    lib,
> -  buildGoModule,
> +  buildGo126Module,

As you saw running with normal `buildGoModule` yields an error `go: go.mod requires go >= 1.25.6 (running go 1.25.5; GOTOOLCHAIN=local)`; `buildGo126Module` uses the release candidate that fixes the problem. But I agree this solution is nicer :)
