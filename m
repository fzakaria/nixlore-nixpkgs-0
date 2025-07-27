From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: does not accept key and cert per sops
Date: Sun, 27 Jul 2025 23:13:08 +0000
Message-ID: <428930.c3124784004@nixpkgs.nixlore.dev>
In-Reply-To: <428930@nixpkgs.nixlore.dev>
References: <428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3124784004
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it also happen if you omit `sops.secrets.<key>.path` and mode?

I tested two completely different configurations:
- Path in sops.secrets: Permission denied
- Path in `cert` and `key`: Generates new certificates.

I only used one of those, never both at the same time.
It does not matter, if I set a mode or not.
