From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Thu, 18 Sep 2025 04:37:14 +0000
Message-ID: <443747.rc2357492486@nixpkgs.nixlore.dev>
In-Reply-To: <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.patch.e4c7d9771539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2357492486
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophernicus/package.nix b/pkgs/by-name/go/gophernicus/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.nixos = nixosTests.gophernicus;
> +  };
> +
> +  meta = {
> +    description = "A modern full-featured (and hopefully) secure gopher daemon";

```suggestion
    description = "Modern full-featured (and hopefully) secure gopher daemon";
```
