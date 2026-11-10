From: "rachitvrma" <rachitvrma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eilmeldung: use system aws-lc and sqlite
Date: Tue, 10 Nov 2026 07:00:14 +0000
Message-ID: <585485.rc4521999611@nixpkgs.nixlore.dev>
In-Reply-To: <585485.rc4513935364@nixpkgs.nixlore.dev>
References: <585485@nixpkgs.nixlore.dev> <585485.rc4513935364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585485#discussion_r4521999611
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
> @@ -21,7 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  buildInputs = [
> +    aws-lc
> +    sqlite
> +  ];
> +
>    nativeBuildInputs = [
> +    pkg-config
>      rustPlatform.bindgenHook

I think tack has a similar issue. It wasn't building on my system.
