From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-test-driver: drop unneeded qemu dep
Date: Sun, 07 Jun 2026 03:55:52 +0000
Message-ID: <523313.c4641352378@nixpkgs.nixlore.dev>
In-Reply-To: <523313@nixpkgs.nixlore.dev>
References: <523313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523313#issuecomment-4641352378
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason you're using `pkgs.qemu` instead of `nodes.machine.virtualisation.qemu.package` for a couple of these tests?
