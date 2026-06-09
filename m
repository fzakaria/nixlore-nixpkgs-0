From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libretro-mame
Date: Tue, 09 Jun 2026 00:21:26 +0000
Message-ID: <528815.c4654754033@nixpkgs.nixlore.dev>
In-Reply-To: <528815@nixpkgs.nixlore.dev>
References: <528815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528815#issuecomment-4654754033
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nix build github:nixos/nixpkgs/e8a1394ebfa6a0267ac1c26959e5672e755f6f85#libretro.mame
> ```

Worked with substitution ofc, but deleting it and running `nix build --offline ...` failed with a similar error to before. I then tried on a second machine and it hangs the whole system after a while?
