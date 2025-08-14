From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_16.nvidia_x11_latest_open
Date: Thu, 14 Aug 2025 21:01:14 +0000
Message-ID: <429624.c3189861599@nixpkgs.nixlore.dev>
In-Reply-To: <429624@nixpkgs.nixlore.dev>
References: <429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429624#issuecomment-3189861599
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. we would not backport new nvidia drivers to stable branches, so if you want to use new kernel, expect the the driver build to fail
2. if you still want to use new kernels, use `nvidiaPackages.mkDriver` to manually switch to a newer nvidia driver, see examples in this thread https://github.com/NixOS/nixpkgs/issues/332350#issuecomment-2271777269

Edit: Also, I'm hiding the lengthy logs in this issue to make this comment more visible.
