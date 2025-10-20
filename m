From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpp: init at 0.6.0
Date: Mon, 20 Oct 2025 16:33:07 +0000
Message-ID: <453653.rc2445536814@nixpkgs.nixlore.dev>
In-Reply-To: <453653.patch.2d401b8df7f1@nixpkgs.nixlore.dev>
References: <453653@nixpkgs.nixlore.dev> <453653.patch.2d401b8df7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453653#discussion_r2445536814
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dplusplus/package.nix b/pkgs/by-name/dp/dplusplus/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  dtools,
> +  libclang,
> +  buildDubPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildDubPackage rec {

replace `rec` with `finalAttrs` or `let` ... `in`
