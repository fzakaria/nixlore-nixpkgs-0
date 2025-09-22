From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Hard-code log directory to /var/log/murmur
Date: Mon, 22 Sep 2025 03:09:40 +0000
Message-ID: <442806.rc2366618618@nixpkgs.nixlore.dev>
In-Reply-To: <442806.rc2365719417@nixpkgs.nixlore.dev>
References: <442806@nixpkgs.nixlore.dev> <442806.rc2365719417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442806#discussion_r2366618618
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -51,6 +51,15 @@ let
> [...]
>  in
>  {
> +
> +  imports = [
> +    (lib.mkRemovedOptionModule [
> +      "services"
> +      "murmur"
> +      "logfile"

Oops. Thank you. See #445130.
