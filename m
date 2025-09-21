From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] COSMIC Beta
Date: Sun, 21 Sep 2025 12:28:35 +0000
Message-ID: <440950.rc2366208847@nixpkgs.nixlore.dev>
In-Reply-To: <440950.patch.40c739d90b78@nixpkgs.nixlore.dev>
References: <440950@nixpkgs.nixlore.dev> <440950.patch.40c739d90b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440950#discussion_r2366208847
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-osd/package.nix b/pkgs/by-name/co/cosmic-osd/package.nix
> @@ -1,39 +1,40 @@
> [...]
> +    rustPlatform.bindgenHook
> +  ];
>  
>    buildInputs = [
>      pulseaudio
>      udev
> +    libinput
> +    pipewire

Same question about pipewire and pulseaudio.
