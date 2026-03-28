From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport 25.11] linux_lqx: remove; linuxKernel.kernels.linux_zen: 6.18.13-zen1 -> 6.19.9-zen1
Date: Sat, 28 Mar 2026 12:39:01 +0000
Message-ID: <504352.c4148007033@nixpkgs.nixlore.dev>
In-Reply-To: <504352@nixpkgs.nixlore.dev>
References: <504352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504352#issuecomment-4148007033
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is backporting the removal the right thing? I guess maybe if it's not getting security updates, but I don't know what our usual policy is for stable.

IMO we should be consistent: either we have a strict backporting policy for kernels because of security, and this means also backporting removals if they're done because of lack of maintenance, or we don't need that strict policy for backporting kernel patches.

Also it is very unlikely people are using this kernel for e.g. production servers. At least I hope. If you're using one of those custom kernels I hope it is desktop use case, so it should be easy to migrate to `linux_zen`.
