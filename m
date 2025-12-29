From: "ndarilek" <ndarilek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accesskit-c: init at 0.18.0
Date: Mon, 29 Dec 2025 00:34:45 +0000
Message-ID: <474821.rc2650019823@nixpkgs.nixlore.dev>
In-Reply-To: <474821.rc2650001666@nixpkgs.nixlore.dev>
References: <474821@nixpkgs.nixlore.dev> <474821.rc2650001666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474821#discussion_r2650019823
X-GitHub-Login: ndarilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/accesskit-c/package.nix b/pkgs/by-name/ac/accesskit-c/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    description = "C bindings for the AccessKit accessibility toolkit";
> +    homepage = "https://github.com/AccessKit/accesskit-c";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ ndarilek ];
> +    platforms = lib.platforms.unix;

What do you mean by this? This is just a library--what would `mainProgram` do here?
