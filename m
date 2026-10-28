From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] isabelle: 2025-2 -> 2026
Date: Wed, 28 Oct 2026 10:43:49 +0000
Message-ID: <579996.rc4399601517@nixpkgs.nixlore.dev>
In-Reply-To: <579996.patch.c9aae3745e85@nixpkgs.nixlore.dev>
References: <579996@nixpkgs.nixlore.dev> <579996.patch.c9aae3745e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579996#discussion_r4399601517
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verit/package.nix b/pkgs/by-name/ve/verit/package.nix
> @@ -35,9 +33,9 @@ gccStdenv.mkDerivation {
> [...]
>    meta = {
>      description = "Open, trustable and efficient SMT-solver";
> -    homepage = "https://verit.loria.fr/";
> +    homepage = "https://www.verit-solver.org/";
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.unix;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ jvanbruegge ];

Happy for you to add me here if you want.
