From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Fri, 16 Jan 2026 09:59:24 +0000
Message-ID: <457782.c3759157585@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-3759157585
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's an accident that previously non-legacy mountpoints can be mounted directly without options = ["zfsutil"]

I guess whether or not this is true, how should nixos-generate-config create a working hardware-configuration.nix for zfs-native mounts?

Or should everybody just use legacy mountpoints?
