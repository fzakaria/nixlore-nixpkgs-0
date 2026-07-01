From: "bentenjamin" <bentenjamin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild boot --flake fails in systemd.unit=rescue.target, but manual switch-to-configuration boot works
Date: Wed, 01 Jul 2026 11:20:57 +0000
Message-ID: <495490.c4853848650@nixpkgs.nixlore.dev>
In-Reply-To: <495490@nixpkgs.nixlore.dev>
References: <495490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495490#issuecomment-4853848650
X-GitHub-Login: bentenjamin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue too. Very frustrating to try and fix without being able to rebuild

> the workaround from above worked:
> 
>     1. run `nixos-rebuild build`
> 
>     2. run `./result/bin/switch-to-configuration boot

Thank you, saved me so much headache. This worked for me too.
