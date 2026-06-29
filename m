From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix{d,f,t}: migrate to by-name
Date: Mon, 29 Jun 2026 21:45:43 +0000
Message-ID: <534012.rc3494884076@nixpkgs.nixlore.dev>
In-Reply-To: <534012.rc3449489801@nixpkgs.nixlore.dev>
References: <534012@nixpkgs.nixlore.dev> <534012.rc3449489801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534012#discussion_r3494884076
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixf/package.nix b/pkgs/by-name/ni/nixf/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      inclyc
> +      Ruixi-rebirth
> +      aleksana
> +      redyf
> +    ];
> +    mainProgram = "nixf-tidy";
> +    platforms = lib.platforms.unix;

Well, `inherit (nixd.meta)`, but yeah
