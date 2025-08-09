From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: Update homeassistant setting
Date: Sat, 09 Aug 2025 23:41:24 +0000
Message-ID: <432380.c3172240429@nixpkgs.nixlore.dev>
In-Reply-To: <432380@nixpkgs.nixlore.dev>
References: <432380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432380#issuecomment-3172240429
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That I can't judge, I guess I only ever used version 2 (started using the software today).

But the old way (`homeassistant = true;`) seems to be still working, probably `zigbee2mqtt` has a fallback for supporting it.

So if compat with the old version requires keeping `homeassistant = true;`, it might be better to just keep the current approach until we really _have_ to delete the old version (no need to break people's setups just for a default config syntax cleanup).

In that case I'd change this PR to `Draft`.
