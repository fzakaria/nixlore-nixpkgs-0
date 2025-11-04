From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse, clickhouse-lts: fix versioning
Date: Tue, 04 Nov 2025 01:04:15 +0000
Message-ID: <458287.rc2488307903@nixpkgs.nixlore.dev>
In-Reply-To: <458287.rc2488278487@nixpkgs.nixlore.dev>
References: <458287@nixpkgs.nixlore.dev> <458287.rc2488278487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458287#discussion_r2488307903
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/update.sh b/pkgs/by-name/cl/clickhouse/update.sh
> @@ -0,0 +1,78 @@
> [...]
> +}
> +
> +fname="$1"
> +echoerr "Working on $fname"
> +shift
> +
> +# Fetch latest tags from the repo, leave only stable and lts, use version sort in reverse order.
> +all_tags=$(curl -s https://api.github.com/repos/ClickHouse/ClickHouse/tags \

Done.
