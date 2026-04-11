From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Sat, 11 Apr 2026 18:26:17 +0000
Message-ID: <503933.rc3068397140@nixpkgs.nixlore.dev>
In-Reply-To: <503933.patch.a783b32e0738@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.patch.a783b32e0738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3068397140
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/music-assistant.nix b/nixos/modules/services/audio/music-assistant.nix
> @@ -82,7 +82,10 @@ in
>        allowedTCPPorts =
>          lib.optional cfg.enable 8097 # Music Assistant stream port
>          ++ lib.optional (lib.elem "airplay" cfg.providers) 7000
> -        ++ lib.optional (lib.elem "sendspin" cfg.providers) 8927;
> +        ++ lib.optional (lib.elem "ariacast" cfg.providers) 12889
> +        ++ lib.optional (lib.elem "sendspin" cfg.providers) 8927
> +        ++ lib.optional (lib.elem "snapcast" cfg.providers) 1780;
> +      allowedUDPPorts = lib.optional (lib.elem "ariacast" cfg.providers) 12888;

And here


```suggestion
```
