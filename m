From: "FovirDev" <FovirDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 7.0.9-zen2 -> 7.0.10-zen1
Date: Sun, 24 May 2026 03:35:34 +0000
Message-ID: <523409.c4527290801@nixpkgs.nixlore.dev>
In-Reply-To: <523409@nixpkgs.nixlore.dev>
References: <523409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523409#issuecomment-4527290801
X-GitHub-Login: FovirDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@returntoreality May I know how did you obtain the hash? I've tried again and my result is the same.

I placed the hash value with `lib.fakeHash`, and ran `nix build .#linuxPackages_zen.kernel` to get this hash.
