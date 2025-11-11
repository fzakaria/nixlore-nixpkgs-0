From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Tue, 11 Nov 2025 01:04:11 +0000
Message-ID: <459872.rc2512462903@nixpkgs.nixlore.dev>
In-Reply-To: <459872.patch.d79eeb4e9dd0@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev> <459872.patch.d79eeb4e9dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#discussion_r2512462903
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rovium/package.nix b/pkgs/by-name/ro/rovium/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    mesa
> +    libGL
> +    libxkbfile
> +    libsecret
> +    expat
> +    alsa-lib
> +    systemd
> +    fontconfig

```suggestion
    alsa-lib
    mesa
    gtk3
    nss
    libxkbfile
    libsecret
```

ELF patching seems to be working with only theses, are the rest deps necessary?
