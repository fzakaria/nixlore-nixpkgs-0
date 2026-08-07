From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 07 Aug 2026 22:23:53 +0000
Message-ID: <547171.rc3739129685@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.673289b13088@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.673289b13088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3739129685
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/config.py
> @@ -0,0 +1,156 @@
> [...]
> +            type=json["type"],
> +        )
> +
> +
> +@dataclass
> +class VarsGeneratorBackend:
> +    name: str
> +    get: Optional[str]

optional huh... write-only back-ends?
