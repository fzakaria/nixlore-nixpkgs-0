From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module System: making class more prevalent in submodule definitions
Date: Sun, 28 Jun 2026 14:01:39 +0000
Message-ID: <536086.c4826325919@nixpkgs.nixlore.dev>
In-Reply-To: <536086@nixpkgs.nixlore.dev>
References: <536086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536086#issuecomment-4826325919
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not necessarily see the need to change the most used classes which are already kind of established, because those could be designated as "officially acknowledged" classes. But I’m not against unifying them given a migration exists.
  
> 1. accepting multiple classes as equivalent, e.g. specify a _list of_ classes at `evalModules` and `submoduleWith`

But while collecting examples, I stumbled across the systemd module system in nixpkgs ([systemd-lib.nix](https://github.com/NixOS/nixpkgs/blob/cb0e8bd5d3c00062a01ef24557152632a19596ce/nixos/lib/systemd-lib.nix) & [systemd-types.nix](https://github.com/NixOS/nixpkgs/blob/cb0e8bd5d3c00062a01ef24557152632a19596ce/nixos/lib/systemd-types.nix)), where it could make sense to make multiple classes `systemd-unit`, `systemd-service`, … and allow matching against multiple classes without wanting to migrate. So it could be useful to implement this either way.
