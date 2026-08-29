From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Sat, 29 Aug 2026 10:46:34 +0000
Message-ID: <552774.c5461883977@nixpkgs.nixlore.dev>
In-Reply-To: <552774@nixpkgs.nixlore.dev>
References: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774#issuecomment-5461883977
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Drop Darwin entirely and ask people to work with VM builders instead. I've heard there are decent solutions these days, e.g. https://github.com/applicative-systems/vzvm which explicitly mentions that it has nested virtualisation!

It even merged into NixOS and can be enabled with a single flag.

However only M3 and above support nested virtualisation.

I personally don't feel like keeping 9p around because of Darwin is worth it; given that on M3 you can just use the nested virt option.
