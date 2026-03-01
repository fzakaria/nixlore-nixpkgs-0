From: "hsiangkao" <hsiangkao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils: invalid argument error when mounting erofs image
Date: Sun, 01 Mar 2026 01:47:43 +0000
Message-ID: <494653.c3978829162@nixpkgs.nixlore.dev>
In-Reply-To: <494653@nixpkgs.nixlore.dev>
References: <494653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494653#issuecomment-3978829162
X-GitHub-Login: hsiangkao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it possible you could upload your `/run/current-system/sw/bin/mount.erofs` here?
obviously,  MS_RDONLY|MS_NOSUID|MS_NODEV|MS_NOEXEC|MS_SYNCHRONOUS|MS_REMOUNT|MS_MANDLOCK|MS_DIRSYNC|MS_NOSYMFOLLOW|MS_NOATIME|MS_NODIRATIME|MS_BIND|MS_MOVE|MS_REC|MS_SILENT|MS_POSIXACL|MS_UNBINDABLE|MS_PRIVATE|MS_SLAVE|MS_SHARED|MS_RELATIME|MS_KERNMOUNT|MS_I_VERSION|MS_STRICTATIME|MS_LAZYTIME|MS_SUBMOUNT|MS_NOREMOTELOCK|MS_NOSEC|MS_BORN|MS_ACTIVE|MS_NOUSER|0x200 is invalid
but I wonder how ["/run/current-system/sw/bin/mount"..., "/root/foo.erofs.img", "/mnt", "-o", "rw"] can achieve that?

I rechecked the mount helper logic, I'm confused now so that I might need to disassemble your binary a bit.
