From: "AmethystNightshade" <AmethystNightshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 10 Dec 2025 11:28:57 +0000
Message-ID: <446307.c3636637574@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3636637574
X-GitHub-Login: AmethystNightshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > @AmethystNightshade hm... I'm unsure if I understand you correctly. So if you set the path in `console.tokenFile` you'll get an error because it tries to write to `/nix/store` but if you _don't_ set `console.tokenFile` then everything works fine?

correct, when set, it tries to modify the console.yaml in /nix/store, doubt there is any way to force it not to short of modifying crowdsec, have not checked to see what got modified when i did a quick hacky patch [here](https://gitlab.com/Amethyst_Nightshade/nixos-flakes/-/blob/f58c37ad1f647681629d845736cee9aec4990651/modules/nixos/crowdsec.nix#L474)
