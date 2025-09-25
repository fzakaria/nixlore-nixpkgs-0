From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] irmago: init at 0.19.0
Date: Thu, 25 Sep 2025 11:02:27 +0000
Message-ID: <445965.rc2378686601@nixpkgs.nixlore.dev>
In-Reply-To: <445965.rc2378568867@nixpkgs.nixlore.dev>
References: <445965@nixpkgs.nixlore.dev> <445965.rc2378568867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445965#discussion_r2378686601
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/irmago/package.nix b/pkgs/by-name/ir/irmago/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    description = "IRMA implementation in Go";
> +    homepage = "https://docs.yivi.app/irma-cli";
> +    license = lib.licenses.asl20;
> +    mainProgram = "irmago";
> +    maintainers = with lib.maintainers; [
> +      jorritvanderheide
> +    ];
> +    platforms = lib.platforms.linux;

Fixed!
