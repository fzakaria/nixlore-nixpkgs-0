From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycapnp: 2.2.2 -> 2.2.3
Date: Wed, 22 Jul 2026 23:42:17 +0000
Message-ID: <527345.c5052747183@nixpkgs.nixlore.dev>
In-Reply-To: <527345@nixpkgs.nixlore.dev>
References: <527345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527345#issuecomment-5052747183
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also breaking pycapnp in 26.05 on macOS, the 2.2.2 -> 2.2.3 release do not contain any breaking changes according to https://github.com/capnproto/pycapnp/blob/master/CHANGELOG.md#v223-2026-05-30 and therefore is eligible for the backport policy.
