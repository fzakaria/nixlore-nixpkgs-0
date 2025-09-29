From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Mon, 29 Sep 2025 16:04:30 +0000
Message-ID: <445935.rc2388506762@nixpkgs.nixlore.dev>
In-Reply-To: <445935.rc2388486747@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev> <445935.rc2388486747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#discussion_r2388506762
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdscript-formatter/package.nix b/pkgs/by-name/gd/gdscript-formatter/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-idlMW8DcWWcYUVYDexAKGp3ByXn8hJ7+mfkItTkD/44=";
> +
> +  cargoBuildFlags = [
> +    "--bin=gdscript-formatter"
> +  ];
> +

Oh cool, didn't know that was a thing. Added!
