From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 5.5 -> 5.5-unstable-2026-01-20
Date: Thu, 22 Jan 2026 06:52:16 +0000
Message-ID: <482548.r3690888268@nixpkgs.nixlore.dev>
In-Reply-To: <482548@nixpkgs.nixlore.dev>
References: <482548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482548#pullrequestreview-3690888268
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. `python3Packages.raylib-python-cffi` is [already failing on darwin](https://hydra.nixos.org/build/318128765).

Is this a severe enough vulnerability that we should backport it?

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
