From: "slendidev" <slendidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wivrn: Bad user service file generated
Date: Tue, 30 Sep 2025 08:18:45 +0000
Message-ID: <447205.c3350598969@nixpkgs.nixlore.dev>
In-Reply-To: <447205@nixpkgs.nixlore.dev>
References: <447205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447205#issuecomment-3350598969
X-GitHub-Login: slendidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did that fix it?

Fixing my wivrn config did not fix it.

> Otherwise I see no issues with the config or the service. Have you tried manually restarting the service? It doesn't reload automatically after a rebuild.

I did reboot and issue persisted. I'll do a `systemd-analyze verify` when I get home and find out exactly what the issue is.
