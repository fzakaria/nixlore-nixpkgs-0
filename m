From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sat, 20 Dec 2025 23:40:45 +0000
Message-ID: <446307.c3678210757@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3678210757
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benjamindoron 

> Oh, I see. With `services.crowdsec.settings.general.api.client.credentials_path` not overridden, or set to a path that doesn't exist, that happens during setup.

May I ask what you mean? :eyes:

> Instead of calling sudo to run cscli, thoughts on giving it a wrapper? This would allow other users to interface with the server though.

I'm only aware of `sudo` :eyes: Could you please give me something like an example? What kind of wrapper would you like to see?
