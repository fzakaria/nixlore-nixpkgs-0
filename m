From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Game/solvitaire
Date: Tue, 09 Jun 2026 14:04:04 +0000
Message-ID: <523730.rc3381249255@nixpkgs.nixlore.dev>
In-Reply-To: <523730.patch.567a89e46241@nixpkgs.nixlore.dev>
References: <523730@nixpkgs.nixlore.dev> <523730.patch.567a89e46241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523730#discussion_r3381249255
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/solvitaire/package.nix b/pkgs/by-name/so/solvitaire/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  strictDeps = true;
> +
> +  buildInputs = [ ncurses ];
> +
> +  makeFlags = [
> +    "CC=${stdenv.cc.targetPrefix}cc"
> +  ];
> +

This is not needed as CC is defined by stdenv default.
```suggestion

```
