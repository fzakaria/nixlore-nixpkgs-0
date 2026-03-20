From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Fri, 20 Mar 2026 17:00:35 +0000
Message-ID: <446307.c4099601175@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4099601175
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm trying something new: I'm trying to avoid `environment.etc` because ~~this is driving me nuts https://emojis.tornaxo7.de/cat_rage.gif~~ due to that `/etc/crowdsec` is created with `root` as the owner and `0750` mode.
This should simplify (I hope https://emojis.tornaxo7.de/peepoPray.png) the module.
