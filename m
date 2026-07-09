From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos-init: boot time regression (1s slower)
Date: Thu, 09 Jul 2026 19:35:03 +0000
Message-ID: <539843.c4928837518@nixpkgs.nixlore.dev>
In-Reply-To: <539843@nixpkgs.nixlore.dev>
References: <539843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539843#issuecomment-4928837518
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what you're reporting here. It seems like you were running without initrd before and now are using an initrd?

Also how does this relate to nixos-init? If anything it might relate to the switch to systemd initrd by default.

Please provide your config or/and a reproducer.
