From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Fri, 25 Sep 2026 15:19:01 +0000
Message-ID: <554125.c5834834344@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5834834344
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but why isn't the nvidia version pinned by nixos the one that matches the kernel?

Because that would still break. Kernel updates to 7.2 -> requires new Nvidia driver -> switch-to-configuration -> now the user space drivers no longer match the old kernel module that is still in use.
