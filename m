From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: fix eval on unsupported systems
Date: Sat, 11 Jul 2026 07:12:48 +0000
Message-ID: <540254.r4676957036@nixpkgs.nixlore.dev>
In-Reply-To: <540254@nixpkgs.nixlore.dev>
References: <540254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540254#pullrequestreview-4676957036
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, always nice to see eval errors fixed.

> I'm not knowledgeable on platforms other than the main three, nor do I know what would be the right way to add support for them in nixpkgs. However, I feel like platforms than are known to work should at least be in `meta.platforms`.
> 
> If you have built it successfully on a `riscv64-linux` system I'm open to adding it, but I will not be able to provide any support for it. If you are willing, you can add yourself as a maintainer.

This is not about building just about evaluating the nix code on other platforms.

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
