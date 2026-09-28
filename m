From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Mon, 28 Sep 2026 16:41:27 +0000
Message-ID: <547171.rc4124727826@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc4115702761@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc4115702761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r4124727826
X-GitHub-Login: prescientmoon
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

Thanks!
