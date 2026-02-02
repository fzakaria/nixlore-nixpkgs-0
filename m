From: "doprz" <doprz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Mon, 02 Feb 2026 05:07:50 +0000
Message-ID: <444137.c3832934959@nixpkgs.nixlore.dev>
In-Reply-To: <444137@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#issuecomment-3832934959
X-GitHub-Login: doprz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a new iced implementation [kavishdevar/librepods#241](https://github.com/kavishdevar/librepods/pull/241), and the old qt one seems to have halted development. Quoting https://github.com/kavishdevar/librepods#linux
> 
> > for the old version see the [Linux README](https://github.com/kavishdevar/librepods/blob/main/linux/README.md). (doesn't have many features, maintainer didn't have time to work on it)
> > new version in development ([kavishdevar/librepods#241](https://github.com/kavishdevar/librepods/pull/241))
> 
> Non-blocking: I think its fine to package the current one still, but better not backport it to stable.

I merged a PR kavishdevar/librepods#382 that adds Nix support onto the branch that introduced the new iced-rs implementation. Feel free to take a look and see if it is of any help.
