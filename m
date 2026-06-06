From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Sat, 06 Jun 2026 05:52:15 +0000
Message-ID: <441904.c4637586971@nixpkgs.nixlore.dev>
In-Reply-To: <441904@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#issuecomment-4637586971
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>if you wanted to make life a little easier it would be `passthru.updateScript = nix-update-script { };`

I don't think `nix-update` can handle the updating of the `replayweb.page` dependency.
If the updating proves to be too much of a hastle, I can write my own `update.sh` script.
