From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] ci.eval.compare: extend the performance comparison script
Date: Wed, 17 Sep 2025 18:10:50 +0000
Message-ID: <443620.rc2356340862@nixpkgs.nixlore.dev>
In-Reply-To: <443620.rc2355082031@nixpkgs.nixlore.dev>
References: <443620@nixpkgs.nixlore.dev> <443620.rc2355082031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443620#discussion_r2356340862
X-GitHub-Login: philiptaron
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

Yeah, let me try to make sure I'm running ruff on every commit. I'll do that now.
