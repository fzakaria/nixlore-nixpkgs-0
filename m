From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qBittorrent: add configFile option
Date: Fri, 24 Jul 2026 22:07:55 +0000
Message-ID: <545150.c5074899588@nixpkgs.nixlore.dev>
In-Reply-To: <545150@nixpkgs.nixlore.dev>
References: <545150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545150#issuecomment-5074899588
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although it works. It's not as convenient as I hoped. The service needs to be manually restarted when there are changes to the config. Additionally the symlink is overwritten by qbit. So all in all a bit cumbersome, I do agree.
> 
> Maybe taking one step back. Do we want a way to pass a `configFile`, or do we actually want a way to pass secrets via files? If we want to pass secrets via files, maybe we can revive #501463.

While I would love to see #501463 implemented nicely, I do think its a needlessly high bar to address this use case.
bar the generator, this service does not have an excess of existing options so there isn't yet much friction to adding more IMO.

Adding a way to pass a config file as its existing format can also serve as a helpful conversion step from non-nix to nix-OS as small of a helper it may be.
