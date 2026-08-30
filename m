From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Sun, 30 Aug 2026 12:47:34 +0000
Message-ID: <533760.rc3889405819@nixpkgs.nixlore.dev>
In-Reply-To: <533760.rc3888198064@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.rc3888198064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r3889405819
X-GitHub-Login: RatCornu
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

A lot of tests rely on a postgresql database from what I see in https://github.com/liamw1/oxibooru/blob/master/server/src/test.rs, so I don't think it would be that simple
