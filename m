From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qdb: init at 1.2
Date: Fri, 27 Feb 2026 21:25:37 +0000
Message-ID: <485117.rc2866268866@nixpkgs.nixlore.dev>
In-Reply-To: <485117.patch.4ed53f204471@nixpkgs.nixlore.dev>
References: <485117@nixpkgs.nixlore.dev> <485117.patch.4ed53f204471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485117#discussion_r2866268866
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdb/package.nix b/pkgs/by-name/qd/qdb/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p $out/bin
> +    cp qdb $out/bin/
> +  '';
> +
> +  meta = {
> +    description = "Quick and dirty brainfuck interpreter";
> +    mainProgram = "qdb";
> +    homepage = "https://brainfuck.com/qdb.c";

```suggestion
    homepage = "https://brainfuck.org/qdb.c";
```
