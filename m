From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass --preserve-env to sudo calls
Date: Wed, 25 Feb 2026 11:12:59 +0000
Message-ID: <491848.c3958534964@nixpkgs.nixlore.dev>
In-Reply-To: <491848@nixpkgs.nixlore.dev>
References: <491848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491848#issuecomment-3958534964
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this doesn't work with sudo-rs, which doesn't support the blanket `--preserve-env` option. The option gets ignored and a warning is printed.
I think that long-term, we should probably maintain a whitelist of env vars to be preserved.
