From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: modernize
Date: Sat, 16 May 2026 08:18:01 +0000
Message-ID: <520747.rc3252511191@nixpkgs.nixlore.dev>
In-Reply-To: <520747.rc3252508685@nixpkgs.nixlore.dev>
References: <520747@nixpkgs.nixlore.dev> <520747.rc3252508685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520747#discussion_r3252511191
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf/package.nix b/pkgs/by-name/fz/fzf/package.nix
> @@ -6,18 +6,20 @@
>    installShellFiles,
>    bc,
>    ncurses,
> -  testers,
> +  versionCheckHook,
>    fzf,

ah right
