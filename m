From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 09:56:01 +0000
Message-ID: <531887.rc3412559959@nixpkgs.nixlore.dev>
In-Reply-To: <531887.r4496302154@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.r4496302154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412559959
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stalwart/stalwart-config.nix b/nixos/tests/stalwart/stalwart-config.nix
> @@ -10,6 +10,8 @@ in
>    services.stalwart = {
>      enable = true;
>  
> +    package = pkgs.stalwart-015x;

This is not necessary and I'd say it's better to leave it out of here, that way we're also testing that the module works with its default package.
