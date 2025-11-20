From: "royce-c" <royce-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/auto-upgrade: Flake URL appears to be getting mangled
Date: Thu, 20 Nov 2025 09:10:58 +0000
Message-ID: <462962.c3556768158@nixpkgs.nixlore.dev>
In-Reply-To: <462962@nixpkgs.nixlore.dev>
References: <462962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462962#issuecomment-3556768158
X-GitHub-Login: royce-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IPv6 requires the address to be enclosed in square brackets when used in a URI. ex: `"git+ssh://git@my_ipv6/nixos-flake"` -> `"git+ssh://git@[my_ipv6]/nixos-flake"`. The auto-upgrade module works fine for me this way.
