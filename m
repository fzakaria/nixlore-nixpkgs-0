From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: Periodic hangs due to cachefile write failures with read-only /etc
Date: Sun, 15 Feb 2026 22:34:35 +0000
Message-ID: <490829.c3905306391@nixpkgs.nixlore.dev>
In-Reply-To: <490829@nixpkgs.nixlore.dev>
References: <490829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490829#issuecomment-3905306391
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can replace this as needed in your config by directly setting the systemd option using mkForce to override the module's existing import command. There should be no need to patch and build zfs just because the import command doesn't match what you need.

If I'd be happy to review a PR but won't be working on this myself given there's a reasonable config level workaround and it is non-standard to have /etc be read only.
