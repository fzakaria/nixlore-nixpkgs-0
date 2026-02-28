From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: Use backtick in description to format the option
Date: Sat, 28 Feb 2026 22:35:56 +0000
Message-ID: <482752.rc2867976498@nixpkgs.nixlore.dev>
In-Reply-To: <482752.patch.e635290bd96d@nixpkgs.nixlore.dev>
References: <482752@nixpkgs.nixlore.dev> <482752.patch.e635290bd96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482752#discussion_r2867976498
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -86,7 +86,7 @@ in
>        type = types.bool;
>        default = false;
>        description = ''
> -        **Deprecated**, please use hardware.nvidia-container-toolkit.enable instead.
> +        **Deprecated**, please use `hardware.nvidia-container-toolkit.enable` instead.

```suggestion
        **Deprecated**, please use {option}`hardware.nvidia-container-toolkit.enable` instead.
```

https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#roles
