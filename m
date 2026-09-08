From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nordvpn fix nix update, 5.2.0 -> 5.3.0
Date: Tue, 08 Sep 2026 15:31:31 +0000
Message-ID: <549793.c5587686371@nixpkgs.nixlore.dev>
In-Reply-To: <549793@nixpkgs.nixlore.dev>
References: <549793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549793#issuecomment-5587686371
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No internet connection after any `nordvpn c xxx`

Hello @chungyinleo. I couldn't reproduce the issue -- `nordvpn c` works even on my host machine (using latest `unstable`). I did have to explicitly set `networking.firewall.checkReversePath = "loose";` because the change in #550306 has not made it to `unstable` yet. Could you provide relevant output of `journalctl -u nordvpnd -b` and `nordvpn version`? Thanks.
