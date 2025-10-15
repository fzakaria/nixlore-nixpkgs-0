From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] garak: init at 0.13.1
Date: Wed, 15 Oct 2025 19:57:37 +0000
Message-ID: <429835.rc2433775046@nixpkgs.nixlore.dev>
In-Reply-To: <429835.rc2433587712@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev> <429835.rc2433587712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835#discussion_r2433775046
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/garak/default.nix b/pkgs/development/python-modules/garak/default.nix
> @@ -0,0 +1,350 @@
> [...]
> +  requests-futures,
> +  requests-mock,
> +  respx,
> +
> +}:
> +
> +let
> +in

Thanks. I tried dropping rec but then id have to move optional-deps too
