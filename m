From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: allow overriding default ssh opts via environment
Date: Tue, 07 Jul 2026 11:18:35 +0000
Message-ID: <538973.rc3535937380@nixpkgs.nixlore.dev>
In-Reply-To: <538973.patch.09bffb616bf3@nixpkgs.nixlore.dev>
References: <538973@nixpkgs.nixlore.dev> <538973.patch.09bffb616bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538973#discussion_r3535937380
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd b/pkgs/by-name/ni/nixos-rebuild-ng/nixos-rebuild.8.scd
> @@ -379,6 +379,13 @@ NIX_PATH
> [...]
>  	Additional options to be passed to ssh on the command line.
>  
> +NIXOS_REBUILD_SSH_DEFAULT_OPTS
> +	Replaces the built-in default ssh options (connection sharing via a
> +	private _ControlMaster_ that is closed on exit). Set it to an empty
> +	string to fall back to the connection sharing configured in
> +	_ssh_config_(5), e.g. to reuse an interactive master and the port
> +	forwards attached to it.

```suggestion
	private _ControlMaster_ that is closed on exit). Set it to an empty
	string to ignore it.
```
