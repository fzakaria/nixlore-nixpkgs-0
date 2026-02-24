From: "mfocko" <mfocko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tft-cli: init at 0.0.38
Date: Tue, 24 Feb 2026 11:55:05 +0000
Message-ID: <485993.rc2846526985@nixpkgs.nixlore.dev>
In-Reply-To: <485993.rc2824490270@nixpkgs.nixlore.dev>
References: <485993@nixpkgs.nixlore.dev> <485993.rc2824490270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485993#discussion_r2846526985
X-GitHub-Login: mfocko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tft-cli/package.nix b/pkgs/by-name/tf/tft-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    click
> +    typer
> +    dynaconf
> +    colorama
> +    requests
> +    rich
> +    ruamel-yaml
> +    setuptools

Done, I'll open an upstream PR to fix it.
