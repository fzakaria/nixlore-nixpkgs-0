From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Mon, 08 Sep 2025 11:24:26 +0000
Message-ID: <440943.c3265847896@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3265847896
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stepbrobd I think eventually we will probably want more stuff around network types, like `bind` types which take an `ipv4:port` or `[ipv6]:port`, and unix socket stuff. I kinda feel like such domain specific types should end up living in the lib.network path that exists. I kinda don't want to clutter the main types.nix as that currently houses basically only core types. Maybe like lib.network.types.

valid argument but i still think types for module system should live under `lib.types`. you could implement everything under `lib/network` and inherit the types in `lib/types.nix` but this also mean you'll lose access to private functions `lib/types.nix`

since i'm very new to `lib` changes, maybe you should follow suggestions from a reviewer with more experience 😝
