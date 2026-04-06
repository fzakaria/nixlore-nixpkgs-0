From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Mon, 06 Apr 2026 07:12:37 +0000
Message-ID: <507060.rc3038334890@nixpkgs.nixlore.dev>
In-Reply-To: <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.patch.3460741a4c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3038334890
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    wayland
> +    libxkbcommon
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 kloak $out/bin/kloak

```suggestion
    install -D kloak $out/bin/kloak
```
