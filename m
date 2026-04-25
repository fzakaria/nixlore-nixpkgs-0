From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Sat, 25 Apr 2026 20:57:07 +0000
Message-ID: <509697.c4320538621@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-4320538621
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I kind of like the `devShellTools` parameter idea, it would make it easier to override which shell gets used as long as it's posix-like (non posix shell users will have to implement their own devShell.nix anyways), and the bootstrap derivations could supply bootstrap bash instead of bashInteractive or ci bash. Plus it means nix no longer has to come up with its own shell from the nixpkgs flake.
