From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kavita: improve credential management
Date: Sat, 03 Oct 2026 18:04:58 +0000
Message-ID: <558963.rc4174245726@nixpkgs.nixlore.dev>
In-Reply-To: <558963.patch.98bccf64d1bf@nixpkgs.nixlore.dev>
References: <558963@nixpkgs.nixlore.dev> <558963.patch.98bccf64d1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558963#discussion_r4174245726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kavita.nix b/nixos/tests/kavita.nix
> @@ -2,7 +2,10 @@
>  {
>    name = "kavita";
>    meta = with pkgs.lib.maintainers; {
> -    maintainers = [ misterio77 ];
> +    maintainers = [

I would recommend to inherit this from the package.
