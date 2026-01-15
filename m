From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-networkd: Add missing DHCP/RA "use" options
Date: Thu, 15 Jan 2026 07:08:48 +0000
Message-ID: <480166.c3753185614@nixpkgs.nixlore.dev>
In-Reply-To: <480166@nixpkgs.nixlore.dev>
References: <480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480166#issuecomment-3753185614
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on making my own PR for the missing options before seeing this one (I've found quite a few so far). I may still make that PR, since it will be significantly larger, but more involved than this one.

Since this is already focusing on the Use* options in [DHCPv4] / [DHCPv6], can you add the missing `UseSIP` for [DHCPv6]? This was one I was looking to disable in my config, and was annoyed was missing.
