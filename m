From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: use pathlib.Path where possible
Date: Mon, 18 Aug 2025 17:17:54 +0000
Message-ID: <434767.c3197783080@nixpkgs.nixlore.dev>
In-Reply-To: <434767@nixpkgs.nixlore.dev>
References: <434767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434767#issuecomment-3197783080
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also appreciate some input on whether we should backport this; it would be nice to have the bug fixed on stable as well, but it is a fairly big refactor that comes with some risk and I'm not sure the tests cover all the ground we should be covering.

- We could backport this fully (and also backport #421916 so we don't have to resolve the merge conflict), after a couple weeks of it being on unstable.
- We could apply the pathlib change only to the known-bad spot, to fix the bug. Not keen on this, as it introduces more divergence between stable and unstable, complicating any other potential backports.
