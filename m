From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sat, 10 Oct 2026 01:21:28 +0000
Message-ID: <543078.rc4235811337@nixpkgs.nixlore.dev>
In-Reply-To: <543078.rc4234749095@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev> <543078.rc4234749095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#discussion_r4235811337
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/nspawn-interactive.nix b/nixos/tests/nixos-test-driver/nspawn-interactive.nix

(I'm sure you know that, just spelling out for onlookers)

It is meta indeed; it's because what it really validates is not a "nixos test" but "interactive viewer that is attached to a running nixos test". I find it useful, even if a bit meta. It should guarantee us we don't break interactive nspawn mode in the future.
