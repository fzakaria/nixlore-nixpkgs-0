From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Sat, 09 May 2026 12:22:01 +0000
Message-ID: <518335.rc3213135571@nixpkgs.nixlore.dev>
In-Reply-To: <518335.patch.34f8ced5b3aa@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev> <518335.patch.34f8ced5b3aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#discussion_r3213135571
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yubal/cli.nix b/pkgs/by-name/yu/yubal/cli.nix
> @@ -0,0 +1,35 @@
> [...]
> +  sourceRoot = "source/packages/yubal";
> +  pyproject = true;
> +
> +  build-system = [
> +    uv-build
> +  ];
> +
> +  dontUsePythonImportsCheck = true;

```suggestion
  pythonImportsCheck = [ "yubal" ];
```
