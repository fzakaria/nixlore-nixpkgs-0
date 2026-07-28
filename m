From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: allow root wrapper to be disabled
Date: Tue, 28 Jul 2026 16:02:36 +0000
Message-ID: <540487.rc3667186360@nixpkgs.nixlore.dev>
In-Reply-To: <540487.rc3566055678@nixpkgs.nixlore.dev>
References: <540487@nixpkgs.nixlore.dev> <540487.rc3566055678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540487#discussion_r3667186360
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -76,6 +76,15 @@ in
>          Enabled by default for Hyprland versions older than 0.41.2.
>        '';
>      };
> +
> +    rootWrapper.enable = lib.mkEnableOption null // {

> I think `""` looks more correct here anyway.

I believe that's a pure stylistic choice.
