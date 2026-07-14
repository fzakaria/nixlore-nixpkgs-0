From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empire-compiler: 0.4.3 -> 2.0.0
Date: Tue, 14 Jul 2026 14:45:07 +0000
Message-ID: <539461.rc3580008880@nixpkgs.nixlore.dev>
In-Reply-To: <539461.patch.c84a84df25c4@nixpkgs.nixlore.dev>
References: <539461@nixpkgs.nixlore.dev> <539461.patch.c84a84df25c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539461#discussion_r3580008880
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/empire-compiler/package.nix b/pkgs/by-name/em/empire-compiler/package.nix
> @@ -9,22 +9,18 @@
> [...]
> +  version = "1.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "bc-security";
>      repo = "empire-compiler";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-HNT1sELoyibXDoRcKkBZiJHIsNY7Hz2fZfHEM93UCBE=";
> +    forceFetchGit = true;

Why do you need forceFetchGit ?
Usually that's to keep some raw command you need to sed after?
