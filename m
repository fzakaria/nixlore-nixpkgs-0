From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: use env var instead of %d
Date: Sun, 12 Jul 2026 21:02:48 +0000
Message-ID: <540984.c4952762446@nixpkgs.nixlore.dev>
In-Reply-To: <540984@nixpkgs.nixlore.dev>
References: <540984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540984#issuecomment-4952762446
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested, I added a small extra config file in the test, which runs flawlessly (and fails without my patch applied). I also took the liberty to change `extraConfigFiles` to a list of paths, otherwise you can't pass a derivation to it (eg pkgs.writeText)
