From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Sun, 20 Sep 2026 21:12:16 +0000
Message-ID: <539500.rc4058101999@nixpkgs.nixlore.dev>
In-Reply-To: <539500.rc4057900694@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.rc4057900694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r4058101999
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -530,7 +530,7 @@ rec {
>          lib.warn
>            "getExe: Package ${
>              lib.strings.escapeNixIdentifier x.meta.name or x.pname or x.name
> -          } does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo \"bar\"."
> +          } does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this error go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo \"bar\"."

ah right...... nice catch....
