From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Fri, 01 Aug 2025 10:00:58 +0000
Message-ID: <429517.rc2247534984@nixpkgs.nixlore.dev>
In-Reply-To: <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2247534984
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +        )
> +      }
> +    )
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = finalAttrs.src.meta // {

```suggestion
  meta = {
```
