From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for DNS, VPN and network servers
Date: Sat, 03 Oct 2026 16:40:40 +0000
Message-ID: <569812.r5401695881@nixpkgs.nixlore.dev>
In-Reply-To: <569812@nixpkgs.nixlore.dev>
References: <569812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569812#pullrequestreview-5401695881
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

everything seems fine now.

also, looked at the sources for the last four, and from what i can tell reading their build configurations:
- `apt-cacher-ng`: only links to libsystemd
- `lokinet`: only links to libsystemd
- `openvpn3`: only links to libsystemd
- `tqftpserv`: built on aarch64-linux with no diffoscope differences, so this should be fine

so these should be fine too

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
