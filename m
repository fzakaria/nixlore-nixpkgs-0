From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pugio: init at 0.1.4
Date: Sun, 23 Nov 2025 15:53:02 +0000
Message-ID: <464238.rc2554168922@nixpkgs.nixlore.dev>
In-Reply-To: <464238.patch.4fa51d887305@nixpkgs.nixlore.dev>
References: <464238@nixpkgs.nixlore.dev> <464238.patch.4fa51d887305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464238#discussion_r2554168922
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pugio/package.nix b/pkgs/by-name/pu/pugio/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-oAC+GweB4rj1zYcUQj3DfxM4ZE4sGfI+JTKeNXN0rRE=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} --prefix PATH : ${

```suggestion
    wrapProgram $out/bin/pugio --prefix PATH : ${
```
