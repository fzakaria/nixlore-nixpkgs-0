From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zigbee2mqtt: allow using mDNS for adapters
Date: Fri, 05 Dec 2025 21:45:50 +0000
Message-ID: <468218.c3618703903@nixpkgs.nixlore.dev>
In-Reply-To: <468218@nixpkgs.nixlore.dev>
References: <468218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468218#issuecomment-3618703903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The insight is mDNS adapters require interface enumeration. That means getifaddrs get called andd that in turn requires AF_NETLINK sockets.
