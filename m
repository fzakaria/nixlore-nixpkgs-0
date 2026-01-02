From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vampire: 4.9 -> 5.0.0
Date: Fri, 02 Jan 2026 04:38:02 +0000
Message-ID: <475823.rc2656819130@nixpkgs.nixlore.dev>
In-Reply-To: <475823.patch.ddd80ed2c743@nixpkgs.nixlore.dev>
References: <475823@nixpkgs.nixlore.dev> <475823.patch.ddd80ed2c743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475823#discussion_r2656819130
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vampire/package.nix b/pkgs/by-name/va/vampire/package.nix
> @@ -56,6 +62,6 @@ stdenv.mkDerivation rec {
>      mainProgram = "vampire";
>      platforms = lib.platforms.unix;
>      license = lib.licenses.bsd3;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ sempiternal-aurora ];

Thanks for volunteering
