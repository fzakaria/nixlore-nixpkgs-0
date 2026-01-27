From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Tue, 27 Jan 2026 10:19:59 +0000
Message-ID: <484169.rc2731279459@nixpkgs.nixlore.dev>
In-Reply-To: <484169.patch.d22cd44de744@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.patch.d22cd44de744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2731279459
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out
> +    cp -r dist/* $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = {
> +    inherit (nixosTests.homer) caddy nginx;

```suggestion
    inherit (nixosTests.bentopdf) caddy nginx;
```

I haven't tested this, but perhaps leftover from copy paste?
