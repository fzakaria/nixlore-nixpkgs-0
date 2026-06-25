From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-test-driver: drop unneeded qemu dep
Date: Thu, 25 Jun 2026 00:53:03 +0000
Message-ID: <523313.c4794879827@nixpkgs.nixlore.dev>
In-Reply-To: <523313@nixpkgs.nixlore.dev>
References: <523313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523313#issuecomment-4794879827
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason you're using `pkgs.qemu` instead of `nodes.machine.virtualisation.qemu.package` for a couple of these tests?

Looks like the way qemu is used in these tests `nodes.machine.virtualisation.qemu.package` isn't accessible so `pkgs.qemu` is needed.
