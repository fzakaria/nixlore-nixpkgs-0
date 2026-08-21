From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] terragrunt: cleanup and enable tests
Date: Fri, 21 Aug 2026 16:22:35 +0000
Message-ID: <555124.rc3831888828@nixpkgs.nixlore.dev>
In-Reply-To: <555124.rc3831857973@nixpkgs.nixlore.dev>
References: <555124@nixpkgs.nixlore.dev> <555124.rc3831857973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555124#discussion_r3831888828
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
> @@ -1,53 +1,136 @@
> [...]
> -  doCheck = false;
> +  excludedPackages = [
> +    "test/flake"
> +  ];
>  
>    ldflags = [
>      "-s"
> +    "-w"

Does it? I've never seen that.
If you have some docs that'd be great
