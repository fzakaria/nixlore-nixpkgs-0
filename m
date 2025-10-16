From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tocaia: init at 0.9.0
Date: Thu, 16 Oct 2025 11:22:50 +0000
Message-ID: <452481.rc2435537774@nixpkgs.nixlore.dev>
In-Reply-To: <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
References: <452481@nixpkgs.nixlore.dev> <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452481#discussion_r2435537774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -a tocaia $out/bin
> +  '';
> +

```suggestion
```
This should be the default behavior of `mkDerivation`.
