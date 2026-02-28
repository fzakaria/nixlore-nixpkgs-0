From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qdb: init at 1.2
Date: Sat, 28 Feb 2026 09:14:35 +0000
Message-ID: <485117.rc2867273644@nixpkgs.nixlore.dev>
In-Reply-To: <485117.rc2866268296@nixpkgs.nixlore.dev>
References: <485117@nixpkgs.nixlore.dev> <485117.rc2866268296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485117#discussion_r2867273644
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdb/package.nix b/pkgs/by-name/qd/qdb/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = {
> +    description = "Quick and dirty brainfuck interpreter";
> +    mainProgram = "qdb";
> +    homepage = "https://brainfuck.com/qdb.c";
> +
> +    # Make any use you like of this software. I can't stop you anyway. :)
> +    license = lib.licenses.publicDomain;

I guess it would then count as a "Unspecified free software license" (which is what Daniel was going for) or "Unfree" (which is what this technically is)
