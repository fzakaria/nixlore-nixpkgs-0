From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Fri, 10 Apr 2026 00:59:50 +0000
Message-ID: <471330.rc3061463278@nixpkgs.nixlore.dev>
In-Reply-To: <471330.rc3060363142@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev> <471330.rc3060363142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#discussion_r3061463278
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -412,6 +412,16 @@ in
>          '';
>        };
>  
> +      enableRecommendedAlgorithms = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

Good idea. I've added this to the release notes. I've added a comment to this issue showing the differences.
