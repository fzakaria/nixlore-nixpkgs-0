From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailspin: 6.1.0 -> 7.0.0
Date: Sat, 03 Oct 2026 19:43:37 +0000
Message-ID: <564448.rc4174570406@nixpkgs.nixlore.dev>
In-Reply-To: <564448.rc4170911136@nixpkgs.nixlore.dev>
References: <564448@nixpkgs.nixlore.dev> <564448.rc4170911136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564448#discussion_r4174570406
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
> @@ -2,28 +2,39 @@
> [...]
> +    # Requires pgrep, which is not provided by procps on non-Linux systems
> +    "--skip=pager_killed_by_ctrl_c_is_a_quiet_quit"
> +
> +    # Requires pgrep, which is not provided by procps on non-Linux systems
> +    "--skip=quitting_the_pager_kills_the_exec_child"
> +
> +    # Requires pgrep, which is not provided by procps on non-Linux systems
> +    "--skip=stream_error_while_paging_kills_the_pager"

Thanks for the suggestion! Applied
