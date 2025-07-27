From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quasar: init at 0-unstable-2024-12-23
Date: Sun, 27 Jul 2025 08:44:36 +0000
Message-ID: <428784.rc2233868625@nixpkgs.nixlore.dev>
In-Reply-To: <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
References: <428784@nixpkgs.nixlore.dev> <428784.patch.50a6b54f416e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428784#discussion_r2233868625
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quasar/package.nix b/pkgs/by-name/qu/quasar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    xorg.libXinerama
> +    xorg.libXext
> +    xorg.libXcursor
> +    jack1
> +  ];
> +
> +  meta = {
> +    description = "Linux-focused fork of Matt Tytel's Vital";

```suggestion
    description = "Linux-focused fork of Matt Tytel's Vital, a spectral warping wavetable synthesizer";
```
