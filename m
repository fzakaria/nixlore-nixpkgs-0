From: "ithinuel" <ithinuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: 0.17.0 -> 1.0.0
Date: Sat, 06 Dec 2025 08:35:58 +0000
Message-ID: <449113.c3619754811@nixpkgs.nixlore.dev>
In-Reply-To: <449113@nixpkgs.nixlore.dev>
References: <449113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449113#issuecomment-3619754811
X-GitHub-Login: ithinuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for what it's worth, this package might be broken before the update: https://github.com/NixOS/nixpkgs/issues/208779

I am seeing this issue on nixos-25.11 where this package is in 0.17.0.

EDIT: I checked in isolation (in a devShell with only this `pkgs.python3.withPackages (ps: [ ps.lief ])` and it works fine.
I'm not sure why it does not work in the other shell, I'll continue investigating.
