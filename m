From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sun, 21 Sep 2025 15:10:29 +0000
Message-ID: <440950.rc2366270578@nixpkgs.nixlore.dev>
In-Reply-To: <440950.rc2366208314@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.rc2366208314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2366270578
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
> @@ -20,38 +20,32 @@
> [...]
>    ];
>  
>    buildInputs = [
>      dbus
>      glib
>      libinput
>      pulseaudio
> +    pipewire

They were added as dependencies for the Pop!_OS package, so probably yes.
