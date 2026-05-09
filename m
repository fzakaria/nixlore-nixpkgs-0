From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Sat, 09 May 2026 11:56:54 +0000
Message-ID: <518335.rc3213109955@nixpkgs.nixlore.dev>
In-Reply-To: <518335.patch.34f8ced5b3aa@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev> <518335.patch.34f8ced5b3aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#discussion_r3213109955
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubal/package.nix b/pkgs/by-name/yu/yubal/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "guillevc";
> +    repo = "yubal";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-SO3KFUDOCBQ7BSf5PujiQ0RaHyiuuIOrmBsw/i0OsF0=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-SO3KFUDOCBQ7BSf5PujiQ0RaHyiuuIOrmBsw/i0OsF0=";
```
Optional, not required.
