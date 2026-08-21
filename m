From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:33:48 +0000
Message-ID: <547171.rc3830593381@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821184695@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821184695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830593381
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py
> @@ -0,0 +1,131 @@
> [...]
> +        type=str,
> +        default=[],
> +        action="append",
> +        help="Generator(s) to force the regeneration of.",
> +    )
> +    gen_parser.add_argument(
> +        "-s",
> +        "--set",

Oh, right. I guess I somehow added the argument and forgot to implement the actual copying of the files. Thanks for pointing it out.
