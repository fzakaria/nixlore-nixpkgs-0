From: "Parth" <Parth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lockbook-desktop: crashes due to a linking error
Date: Tue, 15 Sep 2026 20:19:57 +0000
Message-ID: <563669.c5687525617@nixpkgs.nixlore.dev>
In-Reply-To: <563669@nixpkgs.nixlore.dev>
References: <563669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563669#issuecomment-5687525617
X-GitHub-Login: Parth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to the latest in 26.05 will give you a massive update to this client: https://github.com/lockbook/lockbook/releases, it will hopefully fix this issue for you, but it will also give you a bunch of new features.

Regarding some of the other issues:
- I believe it's fairly standard for a gui to emit it's logs to stdout, as they expect to be invoked via something like dmenu or gnome shell. I imagine if you gave it a go with firefox, nautilus, gnome-activity-monitor it would behave similarly. But this is in-fact an optimized release mode build.
- the version mismatch between our CLI `lockbook` and `lockbook-desktop` should not cause any problems, we just haven't received an update from @r-ryantm for `lockbook` in a while and the logs don't tell us anything useful, so we probably just have to take the time and do a manual update or something.
