From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Sat, 09 May 2026 11:48:21 +0000
Message-ID: <518335.rc3213100912@nixpkgs.nixlore.dev>
In-Reply-To: <518335.patch.34f8ced5b3aa@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev> <518335.patch.34f8ced5b3aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#discussion_r3213100912
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubal/web.nix b/pkgs/by-name/yu/yubal/web.nix
> @@ -0,0 +1,68 @@
> [...]
> +      nodejs
> +    ];
> +    phases = [
> +      "buildPhase"
> +      "installPhase"
> +    ];
> +
> +    impureEnvVars = proxyImpureEnvVars ++ [

```suggestion
    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
```

Ditto
