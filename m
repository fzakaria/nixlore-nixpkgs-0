From: "JakeHillion" <JakeHillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx-loader: init scx-loader at 1.0.16
Date: Mon, 22 Sep 2025 14:37:12 +0000
Message-ID: <445224.c3319454261@nixpkgs.nixlore.dev>
In-Reply-To: <445224@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224#issuecomment-3319454261
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The choice in some downstreams is to stop packaging C schedulers, and I think this is reasonable. They're toy examples, not really useful, and anyone who wants to play with them is probably building from source anyway.

R.e. scx_loader, I'm partially in the loop here, but why doesn't it support C schedulers? Doesn't it simply run a configured binary?

I do agree that the basic systemd service we have now that's configured declaratively is fine for me, but some desktop users enjoy switching scheduler dynamically a lot and doing that without privilege could be useful (if a bit scary).
