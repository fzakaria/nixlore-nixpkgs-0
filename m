From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] log4brains: init at 1.1.0
Date: Mon, 25 Aug 2025 15:57:14 +0000
Message-ID: <436597.rc2298490403@nixpkgs.nixlore.dev>
In-Reply-To: <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
References: <436597@nixpkgs.nixlore.dev> <436597.patch.4f65f55a3a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436597#discussion_r2298490403
X-GitHub-Login: RossSmyth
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

If you really want to go above and beyond you can make a nixos test module. But it's definitely not required.
