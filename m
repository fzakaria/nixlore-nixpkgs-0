From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/scanservjs: settings (host/port) ignored in v3.0.4
Date: Mon, 13 Apr 2026 21:33:07 +0000
Message-ID: <475043.c4239776630@nixpkgs.nixlore.dev>
In-Reply-To: <475043@nixpkgs.nixlore.dev>
References: <475043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475043#issuecomment-4239776630
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seem to be no `package` parameter for `services.scanservjs`, could that be added to the PR?
> 
> Also, how would I test this PR without rebuilding lots of packages? The [Mesa example](https://wiki.nixos.org/wiki/Nixpkgs/Reviewing_changes#:~:text=mesa%20updates%2Fchanges) doesn't work due to the aforementioned issue.

I test it like this https://github.com/rhoriguchi/nixos-setup/blob/eb5c864851fef607370dcf765eeb7f4089a1b18c/modules/default/scanservjs-overlay.nix
