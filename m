From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordo: move to by-name
Date: Tue, 22 Jul 2025 18:04:08 +0000
Message-ID: <427505.rc2223407971@nixpkgs.nixlore.dev>
In-Reply-To: <427505.rc2223342986@nixpkgs.nixlore.dev>
References: <427505@nixpkgs.nixlore.dev> <427505.rc2223342986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427505#discussion_r2223407971
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
> @@ -8,13 +8,13 @@
>    wl-clipboard,
>  }:
>  
> -buildGoModule rec {
> -  pname = "discordo";
> +buildGoModule (finalAttrs: {
> +  name = "discordo";

Hi,
nop is ok (just have edit pname to name so that have change all pname)

Best Regards
