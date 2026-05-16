From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: 8.0.3 -> 9.1.7
Date: Sat, 16 May 2026 13:37:07 +0000
Message-ID: <494397.rc3252869184@nixpkgs.nixlore.dev>
In-Reply-To: <494397.rc3252020549@nixpkgs.nixlore.dev>
References: <494397@nixpkgs.nixlore.dev> <494397.rc3252020549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494397#discussion_r3252869184
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/husky/package.nix b/pkgs/by-name/hu/husky/package.nix
> @@ -2,27 +2,51 @@
> [...]
>      homepage = "https://github.com/typicode/husky";
>      changelog = "https://github.com/typicode/husky/releases/tag/v${version}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ dit7ya ];
> +    maintainers = with lib.maintainers; [
> +      dit7ya
> +      mrdev023
> +    ];

Done ^^
