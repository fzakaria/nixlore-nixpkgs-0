From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gnomeExtensions: bump 2026-07-19
Date: Mon, 20 Jul 2026 14:47:48 +0000
Message-ID: <543561.c5023579592@nixpkgs.nixlore.dev>
In-Reply-To: <543561@nixpkgs.nixlore.dev>
References: <543561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543561#issuecomment-5023579592
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed review, helped a lot. I think the `nixosTests.gnome-extensions` failure isn't just a bad script, I can get it to work when I skip (remove) `ddterm` in https://github.com/NixOS/nixpkgs/blob/9f2a55ff9fb233909636398182d36367ed49364d/nixos/tests/gnome-extensions.nix#L86-L90
So it seems the extension might actually have trouble activating?
`system-monitor-next` should be fixed, I haven't addressed `user-themes-x` yet.
