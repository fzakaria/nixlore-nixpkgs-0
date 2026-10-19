From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 06:35:08 +0000
Message-ID: <575839.rc4310943849@nixpkgs.nixlore.dev>
In-Reply-To: <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev> <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#discussion_r4310943849
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
> @@ -0,0 +1,225 @@
> [...]
> +    mainProgram = "magpie";
> +    maintainers = with lib.maintainers; [ _27Aaron ];
> +    # x86_64-darwin is no longer a Nixpkgs platform.
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];

Use with lib.platforms; darwin ++ linux is enough.
