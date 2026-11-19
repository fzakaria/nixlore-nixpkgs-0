From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: unbreak darwin
Date: Thu, 19 Nov 2026 16:13:54 +0000
Message-ID: <590037.rc4631579555@nixpkgs.nixlore.dev>
In-Reply-To: <590037.rc4621127120@nixpkgs.nixlore.dev>
References: <590037@nixpkgs.nixlore.dev> <590037.rc4621127120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590037#discussion_r4631579555
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
> @@ -24,57 +24,63 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +      python-telegram-bot
> +      boto3
> +      matrix-nio
> +      subliminal
> +
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      cryptography

weird how linux doesn't require it :eyes:
