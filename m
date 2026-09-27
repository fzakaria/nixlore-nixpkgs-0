From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sun, 27 Sep 2026 14:28:16 +0000
Message-ID: <547171.rc4115702761@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.15105385bc2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4115702761
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/args.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/args.py
> @@ -0,0 +1,74 @@
> [...]
> +
> +
> +@dataclass(frozen=True)
> +class SecretsArgs:
> +    file: Optional[Path]
> +    flake: Optional[str]
> +    json: Optional[str]
> +    attr: Optional[str]

Nit: `typing.Optional`, `.List`, `.Dict`, etc., are discouraged. You should instead use `str | None` and lower-case types. See https://github.com/microsoft/pyright/issues/9793#issuecomment-2734467936
