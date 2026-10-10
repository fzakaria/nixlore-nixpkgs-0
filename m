From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: 0-unstable-2026-08-06 -> 0-unstable-2026-10-17
Date: Sat, 10 Oct 2026 21:50:30 +0000
Message-ID: <570847.rc4239326744@nixpkgs.nixlore.dev>
In-Reply-To: <570847.patch.f8c7973f202a@nixpkgs.nixlore.dev>
References: <570847@nixpkgs.nixlore.dev> <570847.patch.f8c7973f202a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570847#discussion_r4239326744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-git-sh/package.nix b/pkgs/by-name/fz/fzf-git-sh/package.nix
> @@ -20,62 +20,71 @@
> [...]
> +    hash = "sha256-pu3qAtY/M5IPfRHGKhC1rFscSCBvgnjaD2KlAXbZ8L0=";
>    };
>  
>    dontBuild = true;
>    doInstallCheck = true;
>  
>    postPatch = ''
>      sed -i \

We really cannot use substituteInPlace here?
