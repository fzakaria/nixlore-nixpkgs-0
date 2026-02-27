From: "hsiangkao" <hsiangkao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils: invalid argument error when mounting erofs image
Date: Fri, 27 Feb 2026 14:17:14 +0000
Message-ID: <494653.c3973193358@nixpkgs.nixlore.dev>
In-Reply-To: <494653@nixpkgs.nixlore.dev>
References: <494653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494653#issuecomment-3973193358
X-GitHub-Login: hsiangkao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rorosen what's your exact kernel? does it enable compression Kconfig? does `dmesg` show anything useful?
Is that commit https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/commit/?id=7c24c409d75ab89b0410951586ac0a56b67b31fb fixes this issue?

also `strace mount -t erofs foo.erofs.img /mnt` is helpful to find where -EINVAL is returned.
