From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elfutils: `run-sysroot.sh` fails
Date: Fri, 05 Dec 2025 14:59:35 +0000
Message-ID: <467866.c3617267094@nixpkgs.nixlore.dev>
In-Reply-To: <467866@nixpkgs.nixlore.dev>
References: <467866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467866#issuecomment-3617267094
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I had misinterpreted a comment: the symlink should be resolved relative to the sysroot, but the kernel version on which I saw this failure does not have this feature. Created an updated patch.
