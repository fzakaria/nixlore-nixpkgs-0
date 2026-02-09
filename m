From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: refactor
Date: Mon, 09 Feb 2026 09:02:20 +0000
Message-ID: <469813.c3870304677@nixpkgs.nixlore.dev>
In-Reply-To: <469813@nixpkgs.nixlore.dev>
References: <469813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469813#issuecomment-3870304677
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot help unfortunately, as I am no longer running my own matrix homeserver and can thus not really test this.
However I read through the added documentation and it looks really good. The only nitpick I would have is to maybe provide an opt-out way which automatically disables the rate limit for the discord mautrix user if synapse is enabled. But this is debatable, I just think that probably most people will want this so it would make a good default instead of just a warning in the docs.
