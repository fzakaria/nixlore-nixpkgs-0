From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.20.1 -> 0.21.0
Date: Wed, 29 Oct 2025 23:59:37 +0000
Message-ID: <454979.rc2476025875@nixpkgs.nixlore.dev>
In-Reply-To: <454979.patch.81618d1a820f@nixpkgs.nixlore.dev>
References: <454979@nixpkgs.nixlore.dev> <454979.patch.81618d1a820f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454979#discussion_r2476025875
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lychee/package.nix b/pkgs/by-name/ly/lychee/package.nix
> @@ -1,37 +1,57 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "lycheeverse";
>      repo = "lychee";
>      rev = "lychee-v${version}";
> -    hash = "sha256-yHIj45RfQch4y+V4Ht7cDMcg5MECejxsbjuE345I/to=";
> +    hash = "sha256-zV3EVFFYU9fR5gXPTyYudE8rgAW3eDjOF3sTJMuXzh4=";
> +    leaveDotGit = true; # used by lychee to determine latest commit date at build time

```
         specified: sha256-zV3EVFFYU9fR5gXPTyYudE8rgAW3eDjOF3sTJMuXzh4=
            got:    sha256-TZcV34qtw1L+7RyEuebkuzS1TejRcaXV8Mj4D4nWh9U=
```

It isn't shown in the log but the source isn't building on hydra: https://hydra.nixos.org/build/311411262

Fixed in https://github.com/NixOS/nixpkgs/pull/456776.
