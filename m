From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11.persistenced: fix eval
Date: Wed, 29 Apr 2026 11:46:14 +0000
Message-ID: <514609.c4343374038@nixpkgs.nixlore.dev>
In-Reply-To: <514609@nixpkgs.nixlore.dev>
References: <514609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514609#issuecomment-4343374038
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to figure out why these flags are even required: https://github.com/NixOS/nixpkgs/commit/fe31fdf43bdb4fa8f3ab59928b6ede6c1232d475

Maybe it used to dynamically generate the bindings from the kernel module, but that doesn't appears to be the case anymore
