From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.1.0
Date: Thu, 21 May 2026 00:45:51 +0000
Message-ID: <522416.rc3277964916@nixpkgs.nixlore.dev>
In-Reply-To: <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
References: <522416@nixpkgs.nixlore.dev> <522416.patch.4feb94fe96b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522416#discussion_r3277964916
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl-unwrapped/package.nix b/pkgs/by-name/sj/sjmcl-unwrapped/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    webkitgtk_4_1
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
```

As `sjmcl` is on Repology, I'm pretty sure this does nothing

See https://github.com/NixOS/nixpkgs/pull/502056
