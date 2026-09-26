From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Sat, 26 Sep 2026 19:28:43 +0000
Message-ID: <543621.c5849190580@nixpkgs.nixlore.dev>
In-Reply-To: <543621@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#issuecomment-5849190580
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering if for some reason my /var/lib/navidrome isn't mounted

Shouldn't be, systemd mounts `{State, Runtime, Cache, Logs, Configuration}Directory` in the root namespace then bind mounts it into whatever namespace the service is running in. I'm not exactly sure what's up. But it works for now.
