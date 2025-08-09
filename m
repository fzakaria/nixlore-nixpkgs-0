From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomlc17: init at 250712
Date: Sat, 09 Aug 2025 01:08:13 +0000
Message-ID: <432041.rc2264174813@nixpkgs.nixlore.dev>
In-Reply-To: <432041.patch.52f6dc3efc4c@nixpkgs.nixlore.dev>
References: <432041@nixpkgs.nixlore.dev> <432041.patch.52f6dc3efc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432041#discussion_r2264174813
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlc17/package.nix b/pkgs/by-name/to/tomlc17/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  doCheck = false; # tries to download toml-test suite
> +
> +  installFlags = [
> +    "prefix=${placeholder "out"}"
> +  ];
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
