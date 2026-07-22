From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-guard: init at 0.12.0
Date: Wed, 22 Jul 2026 14:48:24 +0000
Message-ID: <544428.rc3631234782@nixpkgs.nixlore.dev>
In-Reply-To: <544428@nixpkgs.nixlore.dev>
References: <544428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544428#discussion_r3631234782
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diesel-guard/package.nix b/pkgs/by-name/di/diesel-guard/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Linter for dangerous Postgres migration patterns in Diesel and SQLx";
> +    homepage = "https://github.com/ayarotsky/diesel-guard";
> +    changelog = "https://github.com/ayarotsky/diesel-guard/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    platforms = with lib.platforms; darwin ++ linux ++ windows;

```suggestion
    platforms = lib.platforms.all;
```
Unless I'm missing something, this might be an easier way to write this.
