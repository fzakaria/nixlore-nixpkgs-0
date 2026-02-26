From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eden: ui theming does not work
Date: Thu, 26 Feb 2026 19:13:08 +0000
Message-ID: <494154.c3968658708@nixpkgs.nixlore.dev>
In-Reply-To: <494154@nixpkgs.nixlore.dev>
References: <494154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494154#issuecomment-3968658708
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with KDE theming. Looking at the `kdePackages.plasma-integration` it seems like something that is optional for all packages and just needs to be installed system-wide to take effect, not by particular packages. It also seems to be enabled by `config.services.desktopManager.plasma6` so it should probably take effect automatically for plasma users. I don't see other Qt apps in nixpkgs doing anything special regarding this.

> since you're intending to overhaul the pkg with the forthcoming 0.2.0 release anyway I refrained from opening a PR on this.

It won't be an overhaul, just some minor changes that I wanted to batch together, so feel free to open PRs that fixes stuff I'm not aware of.
