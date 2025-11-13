From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: init at 1.0.0
Date: Thu, 13 Nov 2025 08:01:19 +0000
Message-ID: <459902.rc2522147094@nixpkgs.nixlore.dev>
In-Reply-To: <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
References: <459902@nixpkgs.nixlore.dev> <459902.patch.77aa2ebe23f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459902#discussion_r2522147094
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  libjack2,
> +  libxkbcommon,
> +  lv2,
> +  ninja,
> +  pkg-config,
> +  writableTmpDirAsHomeHook,
> +  darwin,
> +}:

It'd be nice to divide this to categories, like e.g:

https://github.com/NixOS/nixpkgs/blob/5d10c69b7770449aa2d4b59dc0f9cc4a80c757d3/pkgs/by-name/eq/equalx/package.nix#L1-L17
