From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel: zram / zswap module should default to upstream default algorithm
Date: Sun, 15 Mar 2026 12:23:05 +0000
Message-ID: <499759.c4062887428@nixpkgs.nixlore.dev>
In-Reply-To: <499759@nixpkgs.nixlore.dev>
References: <499759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499759#issuecomment-4062887428
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS generally aims to mirror upstream kernel performance defaults unless there is a clear reason to diverge

Can you elaborate where this specific statement comes from? I'm aware that NixOS is trying to maximize using upstream defaults, but that's a guideline not a rule. And in the kernel case, wouldn't the "upstream default" here be the result of `make defconfig` which pretty much isn't what we want, so the statement that we're following the kernel defaults is already debatable, no?
