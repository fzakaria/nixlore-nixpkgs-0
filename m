From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: add an option to control inclusion of gnome-keyring
Date: Mon, 10 Aug 2026 16:01:09 +0000
Message-ID: <551099.c5242735180@nixpkgs.nixlore.dev>
In-Reply-To: <551099@nixpkgs.nixlore.dev>
References: <551099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551099#issuecomment-5242735180
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this necessary? it's already configurable by `gnome.gnome-keyring.enable = false;`. it simply is enabled by default when niri is used; but it's also enabled by default after this change and you still need a similar line to un-enable it. just with this change, it can also be spelled `programs.niri.useGnomeKeyring = false`.

it's symmetric with other options like `useNautilus` and generally fits nixpkgs style, i suppose. 

but like, is it necessary?
