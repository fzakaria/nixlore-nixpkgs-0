From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Wed, 17 Sep 2025 10:39:56 +0000
Message-ID: <443620.rc2355082031@nixpkgs.nixlore.dev>
In-Reply-To: <443620.patch.d80d4a77b707@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev> <443620.patch.d80d4a77b707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#discussion_r2355082031
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/cmp-stats.py b/ci/eval/compare/cmp-stats.py
> @@ -152,8 +165,12 @@ def main():
> [...]
> -    parser.add_argument("before", help="directory containing baseline (data before)")
> -    parser.add_argument("after", help="directory containing comparison (data after)")
> +    parser.add_argument(
> +        "before", help="File or directory containing baseline (data before)"
> +    )
> +    parser.add_argument(
> +        "after", help="File or directory containing comparison (data after)"
> +    )

Seems like some formatting changes in `ci.eval.compare: support passing single files to cmp-stats` should be in the commit prior.
