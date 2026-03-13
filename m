From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use `machinectl shell` and `systemd-run`
Date: Fri, 13 Mar 2026 18:32:15 +0000
Message-ID: <499574.c4057192621@nixpkgs.nixlore.dev>
In-Reply-To: <499574@nixpkgs.nixlore.dev>
References: <499574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499574#issuecomment-4057192621
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll convert this back to a draft PR up until I've confirmed that this either doesn't break NixOps

Given that nixops is pretty dead, I'd say if it's only nixops, we shouldn't bother anymore.

I'm not using this subsystem anywhere anymore, so I have no reason to test. IIRC I ran into this while upgrading from 19.09 to 20.03 which most likely included a systemd daemon restart. It might be worth checking if a declarative NixOS container survives a nixpkgs update with a systemd update being applied with a switch.
