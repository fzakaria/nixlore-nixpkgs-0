From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Fri, 31 Oct 2025 00:16:31 +0000
Message-ID: <452275.c3470775641@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3470775641
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mmlb Thanks for the review For completeness this is what `generate_grammars.py --help` prints out now:
> 
> ```
> 
> Generate grammar information for Helix editor
> 
> positional arguments:
>   languages_toml       path to languages.toml from Helix repository
> 
> options:
>   -h, --help           show this help message and exit
>   -o, --output OUTPUT  output JSON file (default: grammars.json)
>   -j, --jobs JOBS      number of parallel nurl instances (default: 24)
> ```
> 
> (where obviously the default for `JOBS` depend on your machine)

python changes lgtm, I won't chime in on the nix bits except to say I'm +0 (slightly past neutral) on having one-derivation-per-grammar but not super set on it.
