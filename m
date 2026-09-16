From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.21.2 -> 19.0.1, use finalAttrs
Date: Wed, 16 Sep 2026 19:51:06 +0000
Message-ID: <563527.c5703597161@nixpkgs.nixlore.dev>
In-Reply-To: <563527@nixpkgs.nixlore.dev>
References: <563527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563527#issuecomment-5703597161
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! Can that also be set up with ad-hoc systemd-nspawn containers or qemu VMs?

I think build machines requires existing systems. The nixpkgs-review-gha that @pineapplehunter suggests would be a valid choice for ad-hoc tests.

It's also on my longer-term list of things to research but https://github.com/Mic92/tribuchet looks very cool and should work with ad-hoc qemu VMs (but I cannot speak to how it works or if it's simple for nixpkgs-review to invoke it).
