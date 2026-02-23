From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Mon, 23 Feb 2026 21:47:44 +0000
Message-ID: <491086.rc2843248368@nixpkgs.nixlore.dev>
In-Reply-To: <491086.rc2835486400@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev> <491086.rc2835486400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#discussion_r2843248368
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pana/update.sh b/pkgs/by-name/pa/pana/update.sh
> @@ -0,0 +1,61 @@
> [...]
> +    grep -E '^[0-9]+\.[0-9]+\.[0-9]+(\+[0-9]+)?$' | \
> +    sort -V | \
> +    tail -n 1)
> +
> +echo "Latest tag: $latest_tag"
> +
> +latest_version=$latest_tag
> +echo "Latest version: $latest_version"

yes, I completely refactored the script now
