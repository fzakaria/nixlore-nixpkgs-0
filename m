From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pawn-appetit: init at 0.11.0
Date: Mon, 16 Feb 2026 14:49:00 +0000
Message-ID: <483352.rc2812792226@nixpkgs.nixlore.dev>
In-Reply-To: <483352.patch.12eaa179a59e@nixpkgs.nixlore.dev>
References: <483352@nixpkgs.nixlore.dev> <483352.patch.12eaa179a59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483352#discussion_r2812792226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pawn-appetit/package.nix b/pkgs/by-name/pa/pawn-appetit/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs)
> +      pname
> +      version
> +      src
> +      ;
> +    inherit pnpm;
> +    fetcherVersion = 2;

```suggestion
    fetcherVersion = 3;
```
please use the newest version. This probably invalidated the hash.
