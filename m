From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: add cobra as maintainer
Date: Mon, 22 Jun 2026 02:07:41 +0000
Message-ID: <534094.rc3449459602@nixpkgs.nixlore.dev>
In-Reply-To: <534094.patch.734b7129aee5@nixpkgs.nixlore.dev>
References: <534094@nixpkgs.nixlore.dev> <534094.patch.734b7129aee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534094#discussion_r3449459602
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
> @@ -86,6 +86,7 @@ let
>        maintainers = with lib.maintainers; [
>          ryantm
>          sfrijters
> +        cobrasoftware

This change shouldn't be made in the same commit as you adding yourself to the maintainer list.
