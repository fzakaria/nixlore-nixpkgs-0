From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Tue, 21 Oct 2025 09:13:52 +0000
Message-ID: <452275.rc2447410657@nixpkgs.nixlore.dev>
In-Reply-To: <452275.rc2436438426@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev> <452275.rc2436438426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2447410657
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/generate_grammars.py b/pkgs/by-name/he/helix/generate_grammars.py
> @@ -0,0 +1,154 @@
> [...]
> +        default=Path("grammars.json"),
> +        help="Output JSON file (default: grammars.json)",
> +    )
> +    parser.add_argument(
> +        "-j",
> +        "--jobs",
> +        type=int,
> +        default=16,

Done, already wanted to do this but I forgot, thanks
