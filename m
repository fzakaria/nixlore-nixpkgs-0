From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: add functions to fish module
Date: Wed, 02 Sep 2026 16:29:42 +0000
Message-ID: <550580.rc3916331043@nixpkgs.nixlore.dev>
In-Reply-To: <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
References: <550580@nixpkgs.nixlore.dev> <550580.patch.3332411a5b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550580#discussion_r3916331043
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -131,6 +163,57 @@ in
> [...]
> +        description = ''
> +          A set of fish functions, with the attribute name being the function name. Function names cannot be reserved
> +          words or have spaces. These are elements of fish syntax or builtin commands which are essential for the
> +          operations of the shell. Current reserved words are [, _, and, argparse, begin, break, builtin, case,
> +          command, continue, else, end, eval, exec, for, function, if, not, or, read, return, set, status, string,
> +          switch, test, time, and while.
> +
> +          See the documentation for [fish functions](https://fishshell.com/docs/current/cmds/function.html) for further information

```suggestion
          See the documentation for [fish functions](https://fishshell.com/docs/current/cmds/function.html) for further information.
```

Punctuation.
