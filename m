From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Wed, 11 Mar 2026 11:13:39 +0000
Message-ID: <498801.c4038479895@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4038479895
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seems like this doesn't fix the FIDO input, there must be another issue still.
> 
> Can you run `nixos-rebuild-ng` with `--debug` for me to understand where exactly it is asking for the FIDO input?

It's sudo that's using FIDO to authenticate. I can get you the logs later.
