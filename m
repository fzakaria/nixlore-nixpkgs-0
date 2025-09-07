From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: 0.106.1 -> 0.107.0, nushellPlugins.*: update
Date: Sun, 07 Sep 2025 09:31:59 +0000
Message-ID: <439871.c3263620517@nixpkgs.nixlore.dev>
In-Reply-To: <439871@nixpkgs.nixlore.dev>
References: <439871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439871#issuecomment-3263620517
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, of all the plugins that (potentially) requiriere an update, only `semver` and `skim` had a recent release that was not yet taken care of by other PRs so I'll include them here.

Those plugins should be fine as they already derive their version from the `nushell` package as far as my understanding goes:
- formats
- gstat
- polars
- query

These packages are updated here or in other PRs:
- desktop_notifications #439792
- semver #439871
- skim #439871

Already marked as broken are:
- dbus
- net

That leaves:
- hcl
- highlight
- units
I have no idea if they are actually incompatible to `0.107.0`. If someone can report on this, I can mark those as broken as well, otherwise I would like to keep those three out of this PR.
