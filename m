From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome: don't restart gnome-session-monitor.service on switch
Date: Mon, 27 Jul 2026 20:36:14 +0000
Message-ID: <536457.r4791287388@nixpkgs.nixlore.dev>
In-Reply-To: <536457@nixpkgs.nixlore.dev>
References: <536457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536457#pullrequestreview-4791287388
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! This has been bugging me for a while.

- Diff LGTM
- Verified that `gnome-session-monitor.service` restarts when switching from de51b6369f3e5dae8e71ac179f04cf1f42ba936d to 466a092c0e1aafe8d90c43aed89ddd37cbdafc88 on `x86_64-linux`, killing the graphical session
- Verified that `gnome-session-monitor.service` doesn't restart when switching from [de51b6369f3e5dae8e71ac179f04cf1f42ba936d + PR diff] to [466a092c0e1aafe8d90c43aed89ddd37cbdafc88 + PR diff] on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
