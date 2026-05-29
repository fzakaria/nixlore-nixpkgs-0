From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tranquil-pds: init at 0.6.3, tranquil-pds-frontend: init at 0.6.3, nixos/tranquil-pds: init module; nixosTests.tranquil-pds: init
Date: Fri, 29 May 2026 18:07:14 +0000
Message-ID: <525658.rc3326118416@nixpkgs.nixlore.dev>
In-Reply-To: <525658.patch.0b8e37fa0f40@nixpkgs.nixlore.dev>
References: <525658@nixpkgs.nixlore.dev> <525658.patch.0b8e37fa0f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525658#discussion_r3326118416
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tranquil-pds/package.nix b/pkgs/by-name/tr/tranquil-pds/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    url = "https://tangled.org/tranquil.farm/tranquil-pds";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-TORNOFPlbCt4QWNd+bmxkShTUvT/5ynOj+UBYITAhg8=";
> +  };
> +
> +  cargoHash = "sha256-tQk9WQZmaG2XEx5gocPhYd8fZ2cikvduhln5h/w+WZA=";
> +
> +  strictDeps = true;

strictDeps is true by default in fetch rust package. also lets try stuctured attrs
```suggestion
  __stucturedAttrs = true;
```
