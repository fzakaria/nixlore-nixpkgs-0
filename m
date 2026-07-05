From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtui: init at 2.12.2
Date: Sun, 05 Jul 2026 22:02:18 +0000
Message-ID: <501111.rc3525702288@nixpkgs.nixlore.dev>
In-Reply-To: <501111.patch.a139ee4bac40@nixpkgs.nixlore.dev>
References: <501111@nixpkgs.nixlore.dev> <501111.patch.a139ee4bac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501111#discussion_r3525702288
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtui/package.nix b/pkgs/by-name/su/subtui/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=v${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.src.rev}"
> +  ];
> +
> +  buildInputs = [ pkgs.mpv ];

```suggestion
  buildInputs = [ mpv ];
```

And put `mpv` in the function inputs rather than `pkgs`.
