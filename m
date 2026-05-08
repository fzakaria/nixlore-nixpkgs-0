From: "boredsquirrel" <boredsquirrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/AutoUpgrade: run arbitrary commands
Date: Fri, 08 May 2026 21:49:03 +0000
Message-ID: <516224.c4410107144@nixpkgs.nixlore.dev>
In-Reply-To: <516224@nixpkgs.nixlore.dev>
References: <516224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516224#issuecomment-4410107144
X-GitHub-Login: boredsquirrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp I couldn't find your example in that file, but attempted the same here

https://discourse.nixos.org/t/77502

of course this is possible, but it is tedious and not very discoverable. It should be documented for sure, but the point of nix is often to abstract things and make them easier, which is the reason for this issue.

If in fact the service can be fully modified with the `systemd.services.nixos-upgrade.x` settings, that would be a workaround I would say.
