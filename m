From: "0x57e11a" <0x57e11a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 23 Nov 2026 21:54:07 +0000
Message-ID: <552103.c7115068308@nixpkgs.nixlore.dev>
In-Reply-To: <552103@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#issuecomment-7115068308
X-GitHub-Login: 0x57e11a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
> `error: Cannot build '/nix/store/nzxjy09nry0r6a39nn590hpcrjvh3qr1-stalwart-0.16.27.drv'.`
>
> Compilation error trace if that helps
>
>
> ```rust
>    ...
>    Compiling wyz v0.5.1
>    Compiling funty v2.0.0
> warning: aws-lc-sys@0.46.0: Environment Variable found 'AWS_LC_SYS_USE_SYSTEM': '1'
> warning: aws-lc-sys@0.46.0: Value: 1 is true.
> [...]
> ```
blame #537108. should be fixed by #587371. will rebase
