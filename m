From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plenty: init at 0.1.0
Date: Wed, 23 Sep 2026 20:09:50 +0000
Message-ID: <566012.rc4086817268@nixpkgs.nixlore.dev>
In-Reply-To: <566012.patch.8d81db3df4c9@nixpkgs.nixlore.dev>
References: <566012@nixpkgs.nixlore.dev> <566012.patch.8d81db3df4c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566012#discussion_r4086817268
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plenty/package.nix b/pkgs/by-name/pl/plenty/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  meta = {
> +    description = "fish shells unified history";
> +    homepage = "https://github.com/pcarrier/plenty";
> +    license = lib.licenses.unfree;

```suggestion
    license = lib.licenses.mit;
```
What about [this](https://github.com/pcarrier/plenty/blob/d4d5eda28578d1c8e01bfef60235ed435989bd99/Cargo.toml#L9)?
