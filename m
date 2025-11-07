From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: init at 0.34.4
Date: Fri, 07 Nov 2025 12:02:28 +0000
Message-ID: <455502.rc2503125020@nixpkgs.nixlore.dev>
In-Reply-To: <455502.rc2500460266@nixpkgs.nixlore.dev>
References: <455502@nixpkgs.nixlore.dev> <455502.rc2500460266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455502#discussion_r2503125020
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corepack/package.nix b/pkgs/by-name/co/corepack/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  nodejs = nodejs;
> +  nativeBuildInputs = [
> +    finalAttrs.nodejs
> +    yarn-berry
> +    yarn-berry.yarnBerryConfigHook
> +  ];
> +  buildInputs = [
> +    finalAttrs.nodejs

To pass `nodejs` in the `buildInputs`? If I remove it, the `versionCheckHook` fails with `env: node: No such file or directory`
