From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Tue, 26 Aug 2025 14:29:55 +0000
Message-ID: <436597.rc2301193810@nixpkgs.nixlore.dev>
In-Reply-To: <436597.rc2298490403@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.rc2298490403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2301193810
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/log4brains/test-basic-scenario.nix b/pkgs/by-name/lo/log4brains/test-basic-scenario.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    log4brains init --defaults
> +    test -f docs/adr/index.md
> +
> +    log4brains adr new --quiet 'Test ADR'
> +    grep -r 'Test ADR' docs/adr/ >/dev/null
> +
> +    # Note: Preview is difficult to check (and hence not checked):

I guess I'll leave this for a future version :)
