From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add systemd-networkd-batadv
Date: Sat, 04 Oct 2025 19:21:24 +0000
Message-ID: <448380.c3368489511@nixpkgs.nixlore.dev>
In-Reply-To: <448380@nixpkgs.nixlore.dev>
References: <448380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448380#issuecomment-3368489511
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Glad it's well received :)

I think this is something which could be extended down the line. For example three nodes to also test forwarding could be nice. But i figured doing something quick and simple is a good start and extending it is always an option.

In the past i struggeled quite a bit with validating batman bumps. I do have servers where it's used but testing there is always rather involed. So using the kinda awesome abilities of NixOS Tests is a great way to simplify some basic run testing.
