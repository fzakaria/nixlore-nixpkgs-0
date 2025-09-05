From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lxd: fails to start VMs
Date: Fri, 05 Sep 2025 12:45:47 +0000
Message-ID: <440382.c3258226923@nixpkgs.nixlore.dev>
In-Reply-To: <440382@nixpkgs.nixlore.dev>
References: <440382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440382#issuecomment-3258226923
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also don't think you're going to get much support for LXD on NixOS anymore. The [maintainers](https://github.com/NixOS/nixpkgs/blob/8b1d6772cb941597e8b0ca8e19284909d868de8b/pkgs/by-name/lx/lxd-unwrapped-lts/package.nix#L111C1-L111C45) have all removed themselves. The LXD version we have isn't even the latest LTS, which was released in _January 2025_.

This may be a good time to actually remove it completely and guide users to Incus.
