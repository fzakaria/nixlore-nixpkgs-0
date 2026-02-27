From: "hsiangkao" <hsiangkao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils: invalid argument error when mounting erofs image
Date: Fri, 27 Feb 2026 23:44:23 +0000
Message-ID: <494653.c3975739926@nixpkgs.nixlore.dev>
In-Reply-To: <494653@nixpkgs.nixlore.dev>
References: <494653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494653#issuecomment-3975739926
X-GitHub-Login: hsiangkao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rorosen sorry, I think we need `strace -ff mount -t erofs foo.erofs.img /mnt` since it uses the new mount.erofs mount helper, I wonder if there is something wrong.
I really would like to find the root cause so I could fix and release erofs-utils 1.9.1.
