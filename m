From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 7.0.3-zen1 -> 7.0.5-zen1
Date: Sat, 09 May 2026 18:15:11 +0000
Message-ID: <518427.c4413292525@nixpkgs.nixlore.dev>
In-Reply-To: <518427@nixpkgs.nixlore.dev>
References: <518427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518427#issuecomment-4413292525
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @JerrySM64, just out of curiosity, could you help me understand the context behind 12 packages failing to build (nixpkgs-review)?

That are probably modules not compatible with the kernel version from Zen. They probably also fail for other kernels BTW.
