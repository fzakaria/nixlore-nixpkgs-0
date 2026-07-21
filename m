From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diesel-guard: init at 0.12.0
Date: Tue, 21 Jul 2026 23:22:27 +0000
Message-ID: <542319.rc3626354940@nixpkgs.nixlore.dev>
In-Reply-To: <542319@nixpkgs.nixlore.dev>
References: <542319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542319#discussion_r3626354940
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diesel-guard/package.nix b/pkgs/by-name/di/diesel-guard/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    description = "Linter for dangerous Postgres migration patterns in Diesel and SQLx";
> +    homepage = "https://github.com/ayarotsky/diesel-guard";
> +    changelog = "https://github.com/ayarotsky/diesel-guard/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ Dietr1ch ];
> +    mainProgram = "diesel-guard";
> +  };
> +}

```suggestion
})
```
