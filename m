From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hyperv-guest: add GPU-PV (dxgkrnl) support
Date: Sat, 28 Mar 2026 14:31:05 +0000
Message-ID: <502687.c4148174395@nixpkgs.nixlore.dev>
In-Reply-To: <502687@nixpkgs.nixlore.dev>
References: <502687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502687#issuecomment-4148174395
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accidentally, I would have a use case for this in my homelab!

So I might be a bit biased, but I don't see anything wrong with pulling those patches from github:staralt/dxgkrnl-dkms - after all, if it stops working and there's nobody to carry the torch, we can just drop it from NixOS, like we do with other packages.

I do agree it would be better if this was natively supported by Microsoft - but if it works, it works, and nobody's obligated to use this, it's opt-in.

I'll try to find some time to test it tomorrow!
