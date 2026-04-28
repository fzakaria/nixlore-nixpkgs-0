From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Tue, 28 Apr 2026 20:48:42 +0000
Message-ID: <509595.rc3157090203@nixpkgs.nixlore.dev>
In-Reply-To: <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3157090203
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,97 @@ in
> [...]
> +
> +          - `null`: the flag is omitted (regardless of `flagFormat`)
> +          - bool: rendered per `flagFormat.explicitBool`
> +            - `explicitBool = false` (default): `true` emits the bare flag,
> +              `false` is omitted
> +            - `explicitBool = true`: both `true` and `false` are rendered as
> +              explicit arguments via `flagFormat.formatArg`
> +          - string / int: rendered as the option's argument, joined to the

```suggestion
          - string / path / int: rendered as the option's argument, joined to the
```

See above.
