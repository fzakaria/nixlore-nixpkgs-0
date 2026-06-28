From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintaines: remove trepetti
Date: Sun, 28 Jun 2026 15:13:59 +0000
Message-ID: <533708.rc3488086784@nixpkgs.nixlore.dev>
In-Reply-To: <533708.patch.d86f222ad02a@nixpkgs.nixlore.dev>
References: <533708@nixpkgs.nixlore.dev> <533708.patch.d86f222ad02a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533708#discussion_r3488086784
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lemon-graph/package.nix b/pkgs/by-name/le/lemon-graph/package.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://lemon.cs.elte.hu/trac/lemon";
>      description = "Efficient library for combinatorial optimization tasks on graphs and networks";
>      license = lib.licenses.boost;
> -    maintainers = with lib.maintainers; [ trepetti ];
> +    maintainers = [ ];

You can add me as a maintainer here.
