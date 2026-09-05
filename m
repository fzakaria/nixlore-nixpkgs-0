From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: sync gnome circle team packages with upstream
Date: Sat, 05 Sep 2026 22:37:37 +0000
Message-ID: <560266.c5555259368@nixpkgs.nixlore.dev>
In-Reply-To: <560266@nixpkgs.nixlore.dev>
References: <560266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560266#issuecomment-5555259368
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Decided to include the removals anyway. @NixOS/gnome, do you still want to be maintainer for `gnome-mahjongg` or are you fine with removing you from `meta.teams`?

Thanks for asking! Personally, I'd prefer to stay in the loop while the package is still included in `services.gnome.games.enable = true` since we're currently maintainers of all packages in that list of games.

However I can understand if the GNOME team considers maintaining `gnome-mahjongg` out of scope, especially since "GNOME games" is not an official GNOME grouping (anymore?) as far as I understand. In that case, feel free to remove the GNOME team, but I'd appreciate being added as an individual maintainer so I can stay in the loop about it while it's part of `services.gnome.games`.
