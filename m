From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zsh: use absolute path to hostname binary
Date: Thu, 10 Sep 2026 07:46:37 +0000
Message-ID: <527145.c5615018141@nixpkgs.nixlore.dev>
In-Reply-To: <527145@nixpkgs.nixlore.dev>
References: <527145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527145#issuecomment-5615018141
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `inetutils` is not the current default choice in NixOS (maybe because it has a larger closure size?). The current default seems to be `hostname-debian` on linux:
https://github.com/NixOS/nixpkgs/blob/52beca382794c1415d4d9538ee2f36745926d9c3/nixos/modules/tasks/network-interfaces.nix#L1816-L1821
`pkgs.hostname -> pkgs.hostname-debian`

https://github.com/NixOS/nixpkgs/blob/52beca382794c1415d4d9538ee2f36745926d9c3/pkgs/top-level/unixtools.nix#L133-L138
