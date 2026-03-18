From: "sheevy" <sheevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siomon: init at 0.2.2
Date: Wed, 18 Mar 2026 18:13:41 +0000
Message-ID: <501034.c4084632873@nixpkgs.nixlore.dev>
In-Reply-To: <501034@nixpkgs.nixlore.dev>
References: <501034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501034#issuecomment-4084632873
X-GitHub-Login: sheevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I tried locally without `passthru.updateScript` and it did not work. So even if `r-ryantm` can work without it, I prefer to keep it in, so I can have better experience when bumping manually using `nix-shell maintainers/scripts/update.nix --argstr package siomon` when not relying on the bot.
