From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.20.4 -> 1.22.4
Date: Sun, 14 Jun 2026 18:26:40 +0000
Message-ID: <531507.c4702649145@nixpkgs.nixlore.dev>
In-Reply-To: <531507@nixpkgs.nixlore.dev>
References: <531507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531507#issuecomment-4702649145
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's only a few differences I noticed. The derivation is somewhat different with `umu-run` as well as `PROTON_USE_WOW64=1`. I would check which one of these is throwing off `winetricks` to narrow down the issue first.
