From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gpu-screen-recorder: add overlayUI option with UI package
Date: Mon, 11 May 2026 20:30:23 +0000
Message-ID: <519117.rc3221949055@nixpkgs.nixlore.dev>
In-Reply-To: <519117.patch.790b03919754@nixpkgs.nixlore.dev>
References: <519117@nixpkgs.nixlore.dev> <519117.patch.790b03919754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519117#discussion_r3221949055
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -24,19 +31,63 @@ in
> [...]
>          '';
>        };
> -    };
> -  };
>  
> -  config = lib.mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +      overlayUI = {

```suggestion
      ui = {
```
I think `ui` is a good enough option name here.
