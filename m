From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB: RC Version 1.0rc2 fails to build due to new Systemd file installation
Date: Thu, 25 Sep 2025 14:29:59 +0000
Message-ID: <446002.c3334455283@nixpkgs.nixlore.dev>
In-Reply-To: <446002@nixpkgs.nixlore.dev>
References: <446002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446002#issuecomment-3334455283
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably just substitute `/etc` with `$out/lib` and patch the systemd unit further (in this case, replacing `/usr` with `$out`). Ideally upstream should be using PREFIX though.
There's nothing to actually fix in nixpkgs at the moment, nor do we really need to rewrite the entire service from scratch.
