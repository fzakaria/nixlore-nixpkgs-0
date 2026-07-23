From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.pycapnp: 2.2.2 -> 2.2.3
Date: Thu, 23 Jul 2026 00:01:11 +0000
Message-ID: <544716.c5052852432@nixpkgs.nixlore.dev>
In-Reply-To: <544716@nixpkgs.nixlore.dev>
References: <544716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544716#issuecomment-5052852432
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pycapnp is broken in 26.05 on macOS (see https://hydra.nixos.org/build/338950813/nixlog/2), the 2.2.2 -> 2.2.3 release do not contain any breaking changes according to [capnproto/pycapnp@master/CHANGELOG.md#v223-2026-05-30](https://github.com/capnproto/pycapnp/blob/master/CHANGELOG.md?rgh-link-date=2026-07-22T23%3A42%3A17Z#v223-2026-05-30) and therefore is eligible for the backport policy.

- pycapnp now builds on macOS.
- Lix now builds (and *checks* and *install checks*) on macOS.
