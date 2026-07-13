From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Mon, 13 Jul 2026 20:01:04 +0000
Message-ID: <540863.c4962151072@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4962151072
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260713200104.Cbyv8kF8uNo5BJ0S9eqbhmIupZzQUAujewCwYChfduI@z>

Another idea to solve this problem probably easily and prevents changing a lot of files: There could also just be a compatibility layer that is implemented in home-manager to translate the systemd definitions into something that home-manager uses. Kind of like a shim for systemd (nixos) -> systemd (home-manager)
