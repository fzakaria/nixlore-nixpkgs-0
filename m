From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sat, 17 Oct 2026 00:25:54 +0000
Message-ID: <533760.rc4300476444@nixpkgs.nixlore.dev>
In-Reply-To: <533760.rc3888198064@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.rc3888198064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r4300476444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/oxibooru/server.nix b/pkgs/servers/web-apps/oxibooru/server.nix
> @@ -0,0 +1,36 @@
> [...]
> +  cargoHash = "sha256-BGUPR4imND0/glU7Zm2dFoyCY3JNoH69ytk63SNn1MM=";
> +
> +  nativeBuildInputs = [
> +    perl
> +    tomlq
> +  ];
> +
> +  # Test relies on .env

We have postgresqlTestHook
