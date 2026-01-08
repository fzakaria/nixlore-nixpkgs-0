From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Thu, 08 Jan 2026 00:50:25 +0000
Message-ID: <475423.rc2670514970@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2655471382@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2655471382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2670514970
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -174,6 +208,80 @@ in
>            '';
>          };
>  
> +        storage = {
> +          local = lib.mkOption {
> +            type = lib.types.str;

Hmmm, you might be right here. From what I remember it was behaving as I described but it could have changed 🤔
