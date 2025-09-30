From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 06:22:05 +0000
Message-ID: <447360.c3350144010@nixpkgs.nixlore.dev>
In-Reply-To: <447360@nixpkgs.nixlore.dev>
References: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360#issuecomment-3350144010
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no.

I can't reproduce this. I'm also using `--target-host` with the root account, flakes, `nixos-rebuild-ng`. Do you know of anything "special" in your NixOS configuration that I could try reproducing the error with? Anything that would want to restart the systemd user manager? 

> Given the proximity to the critical packages freeze, I would propose reverting that PR unless it can be fixed before Saturday.

Yes, that PR can be reverted if needed because the error that it fixes is rare.
