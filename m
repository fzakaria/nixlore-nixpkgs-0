From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk*,gnome,related: remove 7c6f434c maintainership
Date: Tue, 04 Aug 2026 17:43:20 +0000
Message-ID: <549213.r4857359661@nixpkgs.nixlore.dev>
In-Reply-To: <549213@nixpkgs.nixlore.dev>
References: <549213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549213#pullrequestreview-4857359661
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for maintaining these packages! The GNOME team grew by 3 people yesterday, so hopefully we can absorb some of the workload. It looks like all of the packages you're removing yourself from already set `teams = [ lib.teams.gnome ]`, so we already get notified about changes to these packages. :)

If you don't mind (non-blocking), please remove the empty `maintainers = with lib.maintainers; [ ];` so it doesn't "look unmaintained". (Although that's purely a personal preference, feel free to ignore. `meta.maintainers` will be populated from `meta.teams` anyway.) It also looks like treefmt is failing, so that will need fixing.
