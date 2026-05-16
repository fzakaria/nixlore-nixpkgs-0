From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: modernize
Date: Sat, 16 May 2026 08:15:22 +0000
Message-ID: <520747.rc3252508685@nixpkgs.nixlore.dev>
In-Reply-To: <520747.patch.b1e7706745d7@nixpkgs.nixlore.dev>
References: <520747@nixpkgs.nixlore.dev> <520747.patch.b1e7706745d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520747#discussion_r3252508685
X-GitHub-Login: zowoq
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

```suggestion
```
