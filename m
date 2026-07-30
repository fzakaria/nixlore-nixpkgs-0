From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart_0_16: update server and webui, simplify spam-filter package
Date: Thu, 30 Jul 2026 13:37:42 +0000
Message-ID: <546624.rc3683128285@nixpkgs.nixlore.dev>
In-Reply-To: <546624.patch.0cdf113f3812@nixpkgs.nixlore.dev>
References: <546624@nixpkgs.nixlore.dev> <546624.patch.0cdf113f3812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546624#discussion_r3683128285
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/spam-filter.nix b/pkgs/by-name/st/stalwart_0_16/spam-filter.nix
> @@ -43,19 +18,18 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-mADA62eOHV7cJf4khkLh/OX0eQHRUus6nlGkieGFsKA=";
>    };
>  
> -  __structuredAttrs = true;

Was this set to true by default? If not, we should keep it.
