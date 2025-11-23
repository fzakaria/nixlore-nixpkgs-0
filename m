From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: function 'anonymous lambda' called with unexpected argument 'minimal'
Date: Sun, 23 Nov 2025 10:02:48 +0000
Message-ID: <464204.c3567746597@nixpkgs.nixlore.dev>
In-Reply-To: <464204@nixpkgs.nixlore.dev>
References: <464204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464204#issuecomment-3567746597
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If nixos-rebuild works, this is probably an issue with your home manager configuration, which is better suited on their bugtracker.
> 
> Well, I didn't made any kind of changes to my home manager configuration all i did was, update my flake.lock file using `sudo nix flake update` command, rebuild the system which was successful but rebuilding my home manager showed this error, everything worked fine until I updated my flake.lock file today.

While the issue might be caused by a change in nixpkgs (I don't really know because your description isn't enough to assess that), it'd still be the responsibility of home manager to adjust to these changes. However, I just updated a machine about an hour ago that also uses home manager (though as a nixos module) and is on unstable, and there were no errors.
