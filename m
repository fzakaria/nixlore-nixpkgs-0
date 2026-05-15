From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Fri, 15 May 2026 13:39:16 +0000
Message-ID: <516438.rc3248548849@nixpkgs.nixlore.dev>
In-Reply-To: <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev> <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#discussion_r3248548849
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/anyproto/anytype-cli/core.Version=v${finalAttrs.version}"
> +  ];
> +
> +  meta = with lib; {

`changelog` attr pointing to `https://github.com/anyproto/anytype-cli/releases/tag/${finalAttrs.src.version}` should be added.
