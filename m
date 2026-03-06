From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaspr_cli: init at 0.23.0
Date: Fri, 06 Mar 2026 05:41:00 +0000
Message-ID: <491081.rc2893949494@nixpkgs.nixlore.dev>
In-Reply-To: <491081.rc2893251761@nixpkgs.nixlore.dev>
References: <491081@nixpkgs.nixlore.dev> <491081.rc2893251761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491081#discussion_r2893949494
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jaspr_cli/update.nix b/pkgs/by-name/ja/jaspr_cli/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +  common-updater-scripts,
> +  nix-update,
> +  yq-go,
> +  dart,
> +  nix,
> +}:
> +let
> +  name = "update-jaspr_cli";

Given that the pname is staying the way it is because of:
https://github.com/NixOS/nixpkgs/blob/943ba5b1a58e68eb9a2c284ba6e3b30ebfe45abe/pkgs/README.md?plain=1#L425
and that naming conventions in Nix used to require all snake_case for technical reasons (more like a limitation) and in linux snake_case is generally the convention, should I go for all snake_case for consistency?

What I wouldn't like to do is have mixed namings, meaning pname being snake_case and shell app name being kebab-case. This just seems a bit messy to me.
