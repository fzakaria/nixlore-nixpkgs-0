From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Sat, 28 Feb 2026 10:31:52 +0000
Message-ID: <491086.c3976903117@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3976903117
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't seen the earlier versions, but yeah `nix eval` requires experimental features to be enabled, so it's not usually used in nixpkgs, and if you do, you should also pass `--extra-experimental-features nix-command` to nix, since not everyone has this enabled on their systems.

I don't have strong feelings either way, but I do see the `BASH_SOURCE` version all over the place in nixpkgs, it seems like a perfectly fine option to me. If you stick with getting the info from nix, then I'd suggest using `nix-instantiate --eval`, to avoid needing experimental features.
