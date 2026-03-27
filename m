From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gws: 0.16.0 -> 0.22.1
Date: Fri, 27 Mar 2026 08:26:52 +0000
Message-ID: <503948.rc2999641137@nixpkgs.nixlore.dev>
In-Reply-To: <503948.r4019613720@nixpkgs.nixlore.dev>
References: <503948@nixpkgs.nixlore.dev> <503948.r4019613720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503948#discussion_r2999641137
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      imalison
> +      qweered
> +    ];
> +    mainProgram = "t3code";
> +  };
> +})

```suggestion
```
You already have a PR open for t3code [here](https://github.com/NixOS/nixpkgs/pull/497465). Please remove that commit from this one.
