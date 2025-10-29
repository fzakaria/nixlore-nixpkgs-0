From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdl: allow click >= 8.2.0, enable across linux and darwin
Date: Wed, 29 Oct 2025 02:53:00 +0000
Message-ID: <454624.rc2471591741@nixpkgs.nixlore.dev>
In-Reply-To: <454624.patch.68c01a5d5a80@nixpkgs.nixlore.dev>
References: <454624@nixpkgs.nixlore.dev> <454624.patch.68c01a5d5a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454624#discussion_r2471591741
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdl/package.nix b/pkgs/by-name/an/animdl/package.nix
> @@ -55,12 +56,11 @@ python3Packages.buildPythonApplication {
> [...]
>      description = "Highly efficient, powerful and fast anime scraper";
>      homepage = "https://github.com/justfoolingaround/animdl";
> -    license = licenses.gpl3Only;
> -    mainProgram = "animdl";
> -    maintainers = with maintainers; [ passivelemon ];
> -    platforms = [ "x86_64-linux" ];
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "animdl-kr";

```suggestion
    mainProgram = "animdl";
```
