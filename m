From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.flet: fix build
Date: Thu, 19 Feb 2026 12:09:57 +0000
Message-ID: <489062.rc2827481044@nixpkgs.nixlore.dev>
In-Reply-To: <489062.rc2791578460@nixpkgs.nixlore.dev>
References: <489062@nixpkgs.nixlore.dev> <489062.rc2791578460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489062#discussion_r2827481044
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
> @@ -28,9 +34,15 @@ buildPythonPackage rec {
>  
>    sourceRoot = "${src.name}/sdk/python/packages/flet";
>  
> -  build-system = [ poetry-core ];
> +  build-system = [
> +    poetry-core
> +    setuptools

It is just needed.
https://github.com/user-attachments/assets/8003def0-3948-41ec-a8af-84599b169c8c
