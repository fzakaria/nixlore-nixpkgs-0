From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Sat, 23 May 2026 17:54:13 +0000
Message-ID: <523427.c4526129367@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4526129367
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

psure that's because of https://github.com/containers/bubblewrap/commit/c7c494d7e0fc96dce11093928e56102621dfdca4 + https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/steam.nix#L227
