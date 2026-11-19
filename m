From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] non-mixer-xt, non-timeline-xt: init at 2.0.15, 2.0.9
Date: Thu, 19 Nov 2026 17:24:04 +0000
Message-ID: <573844.rc4632492045@nixpkgs.nixlore.dev>
In-Reply-To: <573844.patch.f6706e1fa41f@nixpkgs.nixlore.dev>
References: <573844@nixpkgs.nixlore.dev> <573844.patch.f6706e1fa41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844#discussion_r4632492045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/non-mixer-xt/package.nix b/pkgs/by-name/no/non-mixer-xt/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    libxext
> +    libx11
> +    libxft
> +    libxrender
> +  ];
> +
> +  # Bundling Steinberg's VST3 SDK submodule just for this is unnecessary;
> +  # VST2/LV2/CLAP/LADSPA cover plugin needs without it.

```suggestion
  # Bundling Steinberg's VST3 SDK submodule just for this is unnecessary
```
