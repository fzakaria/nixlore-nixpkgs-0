From: "Ratakor" <Ratakor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: init module
Date: Thu, 09 Oct 2025 23:07:56 +0000
Message-ID: <439935.rc2418135547@nixpkgs.nixlore.dev>
In-Reply-To: <439935.rc2415531937@nixpkgs.nixlore.dev>
References: <439935@nixpkgs.nixlore.dev> <439935.rc2415531937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439935#discussion_r2418135547
X-GitHub-Login: Ratakor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pmount.nix b/nixos/modules/programs/pmount.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "root";
> +    group = "root";
> +    source = getExe' package command;
> +  };
> +in
> +{
> +  options.programs.pmount = {
> +    enable = mkEnableOption ''

I reworded it.
