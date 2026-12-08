From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/fail2ban: Add `actions` and `filters` options
Date: Tue, 08 Dec 2026 20:34:09 +0000
Message-ID: <565770.rc4847328730@nixpkgs.nixlore.dev>
In-Reply-To: <565770.rc4846825702@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev> <565770.rc4846825702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770#discussion_r4847328730
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
> @@ -1,7 +1,11 @@
> -{ pkgs, ... }:
> +{ pkgs, lib, ... }:
>  {
>    name = "fail2ban";
>  
> +  meta.maintainers = with lib.maintainers; [

I assume the same should be done for the module.
