From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart_frog_cli: init at 1.2.14
Date: Fri, 06 Mar 2026 01:26:14 +0000
Message-ID: <491078.rc2893246975@nixpkgs.nixlore.dev>
In-Reply-To: <491078.patch.8d12ed00a0a9@nixpkgs.nixlore.dev>
References: <491078@nixpkgs.nixlore.dev> <491078.patch.8d12ed00a0a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491078#discussion_r2893246975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dart_frog_cli/update.nix b/pkgs/by-name/da/dart_frog_cli/update.nix
> @@ -0,0 +1,64 @@
> [...]
> +  writeShellApplication,
> +  common-updater-scripts,
> +  nix-update,
> +  yq-go,
> +  dart,
> +  nix,
> +}:
> +let

Please apply the same changes as I already wrote in the other 2 PRs.
