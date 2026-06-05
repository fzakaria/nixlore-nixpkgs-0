From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-cli: 1.0.15433482 -> 1.0.15498356
Date: Fri, 05 Jun 2026 04:22:45 +0000
Message-ID: <528205.rc3360343643@nixpkgs.nixlore.dev>
In-Reply-To: <528205.patch.d2c4a7e1a309@nixpkgs.nixlore.dev>
References: <528205@nixpkgs.nixlore.dev> <528205.patch.d2c4a7e1a309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528205#discussion_r3360343643
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-cli/package.nix b/pkgs/by-name/an/android-cli/package.nix
> @@ -8,18 +8,19 @@
>  }:
>  
>  let
> +  version = "1.0.15498356";
>    platformData = {
>      x86_64-linux = {
> -      url = "https://dl.google.com/android/cli/latest/linux_x86_64/android-cli";

yep, my bad
