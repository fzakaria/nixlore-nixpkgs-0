From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Tue, 13 Jan 2026 09:22:09 +0000
Message-ID: <479132.rc2685581791@nixpkgs.nixlore.dev>
In-Reply-To: <479132.rc2685449707@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.rc2685449707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2685581791
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -35,24 +36,20 @@ let
> [...]
> -        --filter=./packages/opencode \
> -        --force \
> +        --os="*" \
>          --frozen-lockfile \
>          --ignore-scripts \
>          --no-progress \
> -        --os="*" \
> -        --production

it is needed for opencode-desktop
