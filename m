From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tu: init at 0.4.0
Date: Fri, 01 Aug 2025 07:58:41 +0000
Message-ID: <429457.rc2247257535@nixpkgs.nixlore.dev>
In-Reply-To: <429457.patch.e48861432974@nixpkgs.nixlore.dev>
References: <429457@nixpkgs.nixlore.dev> <429457.patch.e48861432974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429457#discussion_r2247257535
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tu/package.nix b/pkgs/by-name/tu/tu/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CLI tool to convert a natural language date/time string to UTC";
> +    homepage = "https://github.com/ad-si/tu";
> +    changelog = "https://github.com/ad-si/tu/blob/v${finalAttrs.version}/changelog.md";
> +    license = lib.licenses.unfree; # FIXME: ask upstream

```suggestion
    license = lib.licenses.isc;
```

https://github.com/ad-si/tu/blob/main/Cargo.toml#L12
