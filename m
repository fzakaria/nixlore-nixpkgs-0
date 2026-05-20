From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopuz: init at 0.6.0
Date: Wed, 20 May 2026 16:27:49 +0000
Message-ID: <518849.rc3275531228@nixpkgs.nixlore.dev>
In-Reply-To: <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
References: <518849@nixpkgs.nixlore.dev> <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518849#discussion_r3275531228
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    alsa-lib
> +    openssl
> +    xdotool
> +    wayland
> +    dbus
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +  ];

```suggestion
```

If there are no Darwin-only deps, remove this.
