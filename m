From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrasect: init at 2025-08-27
Date: Tue, 16 Sep 2025 07:41:06 +0000
Message-ID: <435093.rc2351264815@nixpkgs.nixlore.dev>
In-Reply-To: <435093.patch.6497c8c0a09a@nixpkgs.nixlore.dev>
References: <435093@nixpkgs.nixlore.dev> <435093.patch.6497c8c0a09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435093#discussion_r2351264815
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydrasect/package.nix b/pkgs/by-name/hy/hydrasect/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "88161c6d8dce16bf832599cf8ab544bbe5857c00";
> +    hash = "sha256-Na7MlT+OXHZBtCKqJ0IzK4k3XfvQhsY+lnUJFG66YDU=";
> +  };
> +
> +  cargoHash = "sha256-muqG74Ze6aUURPutuKlXvq5ayglJ7TGAzeji89lsoLk=";
> +
> +  meta = {
> +    description = "The tool that makes bisecting nixpkgs pleasant.";

```suggestion
    description = "Tool that makes bisecting nixpkgs pleasant";
```
