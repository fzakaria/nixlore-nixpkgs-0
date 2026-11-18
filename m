From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 10:13:06 +0000
Message-ID: <589544.rc4612215644@nixpkgs.nixlore.dev>
In-Reply-To: <589544.patch.6bcd9bffa2de@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.patch.6bcd9bffa2de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4612215644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/calendaring-config/default.nix b/pkgs/development/python-modules/calendaring-config/default.nix
> @@ -42,15 +42,16 @@ buildPythonPackage (finalAttrs: {
> [...]
>      license =
>        with lib.licenses;
>        OR [
>          asl20
>          gpl3Plus
>        ];
> -    maintainers = [ lib.maintainers.dotlambda ];
> +    maintainers = with lib.maintainers; [ dotlambda ];

Why are you doing this?
