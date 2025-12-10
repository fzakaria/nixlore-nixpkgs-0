From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 10 Dec 2025 12:14:11 +0000
Message-ID: <446307.c3636798172@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3636798172
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> correct, when set, it tries to modify the console.yaml in /nix/store, doubt there is any way to force it not to short of modifying crowdsec, have not checked to see what got modified when i did a quick hacky patch [here](https://gitlab.com/Amethyst_Nightshade/nixos-flakes/-/blob/f58c37ad1f647681629d845736cee9aec4990651/modules/nixos/crowdsec.nix#L474)

Hm... I'm thinking about moving the `console.yaml` to `/var/lib/crowdsec` then.
