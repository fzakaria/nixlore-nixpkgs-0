From: "favonia" <favonia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloudflare-ddns: package new options and update assertions
Date: Mon, 06 Apr 2026 15:39:14 +0000
Message-ID: <505505.c4193234755@nixpkgs.nixlore.dev>
In-Reply-To: <505505@nixpkgs.nixlore.dev>
References: <505505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505505#issuecomment-4193234755
X-GitHub-Login: favonia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MiniHarinn Hi, I made three further revisions:

- explicitly marked `ip4DefaultPrefixLen` and `ip6DefaultPrefixLen` as experimental
- removed `cloudflare.doh` and `static.empty` from common values (I added `static.empty` in my previous attempts)
- added `AF_NETLINK` that I believe is needed by `local.iface:<iface>` to query addresses on an interface on Linux
