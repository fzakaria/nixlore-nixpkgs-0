From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Sat, 22 Nov 2025 16:43:58 +0000
Message-ID: <461605.c3566873597@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3566873597
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > error: Cannot build '/nix/store/aa5pkwqgkaaw35hb12kasa0pcfvy1q77-python3.13-rapidocr-onnxruntime-1.4.4.drv'.
> > 
> > 
> > Not seeing this on `x86_64-linux` and `master`. How can we reproduce this?
> 
> I have nothing special here: https://github.com/spiage/nixos-config/blob/ddcf5d3e0fc27acd683a92d675aa4e6798cf15f6/machines/i9.nix#L386-L398

It looks like you're building directly from `master` and I don't see what machine type you're using. (x86_64-linux, presumably?) These are both things we need to know when you're reporting a problem.
