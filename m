From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: accept path-typed options
Date: Tue, 09 Jun 2026 20:46:18 +0000
Message-ID: <526839.rc3383741331@nixpkgs.nixlore.dev>
In-Reply-To: <526839.rc3336867710@nixpkgs.nixlore.dev>
References: <526839@nixpkgs.nixlore.dev> <526839.rc3336867710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526839#discussion_r3383741331
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -26,6 +26,8 @@ let
>            toString v
>          else if lib.isString v then
>            v
> +        else if lib.isPath v then
> +          v

Nothing would get discarded, since string context gets preserved. But either way, I don't have permissions to merge this - this was the only aspect that jumped out to me.
