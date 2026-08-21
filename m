From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:22:09 +0000
Message-ID: <547171.rc3830513514@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821188057@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821188057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830513514
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/cli.py
> @@ -0,0 +1,131 @@
> [...]
> +    parser.add_argument(
> +        "--dry-run",
> +        action="store_true",
> +        help="Print what would be done without executing",
> +    )
> +
> +    parser.add_argument(
> +        "--no-sandbox",

Hmm, could you provide more details? I tried it locally and it seems to work just fine
