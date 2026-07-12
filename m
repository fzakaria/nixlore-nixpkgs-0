From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Sun, 12 Jul 2026 13:51:30 +0000
Message-ID: <540863.c4951420505@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4951420505
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260712135130.lddpe6bbAgYFEkQ-AAWAMmEd8S_N_0M4ZWQDnHpB8nI@z>

@zimward:
> i do think it would be better to have specific system dependent options in the same directory as the main modular service (like a convention to have `<init-system name>.nix` for the specific options next to the `service-<name>.nix`

i think we need some better discoverability than just file path names, if we want to search.nixos.org to answer which modular services are supported for nixos user services.

in addition, having nixos/finix stuff in `pkgs/` feels like a layer violation, that additionally raises questions on who does vs does not get to be in there.

@Eveeifyeve:
context switching:
> now I have to create a pr in finix, merge it first then merge the upstream pr.

i maybe expected you to say 'PR to nixpkgs first then to finix', but your mentioned order seems the other way around. could you maybe explain a bit further what you meant by having to PR to finix first this way?
