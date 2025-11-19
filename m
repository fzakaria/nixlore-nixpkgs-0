From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qui: init at 1.7.0
Date: Wed, 19 Nov 2025 23:24:11 +0000
Message-ID: <462564.rc2543862722@nixpkgs.nixlore.dev>
In-Reply-To: <462564.patch.dd97d6d4a55e@nixpkgs.nixlore.dev>
References: <462564@nixpkgs.nixlore.dev> <462564.patch.dd97d6d4a55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462564#discussion_r2543862722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    pnpmDeps = pnpm_9.fetchDeps {
> +      inherit (finalAttrs')
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      fetcherVersion = 1;

```suggestion
      fetcherVersion = 2;
```
please use version 2
