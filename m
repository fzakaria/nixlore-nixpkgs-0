From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 7.0.9-zen2 -> 7.0.10-zen1
Date: Sun, 24 May 2026 08:05:12 +0000
Message-ID: <523409.c4527792825@nixpkgs.nixlore.dev>
In-Reply-To: <523409@nixpkgs.nixlore.dev>
References: <523409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523409#issuecomment-4527792825
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I think the difference is that nix-prefetch-url uses the nix base 32 encoding. So your hash is just in base64, which should be fine.
