From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lustrate: init module, for systemd initrd
Date: Mon, 07 Dec 2026 00:09:13 +0000
Message-ID: <509036.c7467640169@nixpkgs.nixlore.dev>
In-Reply-To: <509036@nixpkgs.nixlore.dev>
References: <509036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509036#issuecomment-7467640169
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also to add that lustrate was not an install mechanism but rather a way to get rid of all the mutable state (by moving it to /old) on a NixOS box, a factory reset of sorts. I'm not sure if there's a way to do this now without reinstalling, and it's not clear why we should reinstall given that the /nix/store is immutable.
