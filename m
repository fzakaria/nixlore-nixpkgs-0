From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bats: add usage example to longDescription
Date: Sun, 11 Jan 2026 03:03:22 +0000
Message-ID: <478728.rc2679182353@nixpkgs.nixlore.dev>
In-Reply-To: <478728.patch.43cfd42b4d8e@nixpkgs.nixlore.dev>
References: <478728@nixpkgs.nixlore.dev> <478728.patch.43cfd42b4d8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478728#discussion_r2679182353
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
> @@ -255,6 +255,21 @@ resholve.mkDerivation rec {
> [...]
>      description = "Bash Automated Testing System";
> +    longDescription = ''
> +      Bats can be extended with libraries. The available libraries are:
> +
> +        bats-assert
> +        bats-file
> +        bats-detik
> +        bats-support

```suggestion
      - `bats-assert`
      - `bats-file`
      - `bats-detik`
      - `bats-support`
```
