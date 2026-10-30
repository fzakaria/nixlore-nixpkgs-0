From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: fix arm build failure
Date: Fri, 30 Oct 2026 10:05:04 +0000
Message-ID: <579778.c6520104454@nixpkgs.nixlore.dev>
In-Reply-To: <579778@nixpkgs.nixlore.dev>
References: <579778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579778#issuecomment-6520104454
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! We're currently seeing this on `staging-next`: https://hydra.nixos.org/build/351413229. Mind retargeting to `staging-next` and making the patch conditional on `stdenv.hostPlatform.isAarch64` so that we don't have to rebuild on `x86_64-linux`?

It would also be great if you could add a comment about why the patch is needed.
