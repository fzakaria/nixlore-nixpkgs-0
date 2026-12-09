From: "MiggL" <MiggL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lessc: prune deps before installing
Date: Wed, 09 Dec 2026 14:29:22 +0000
Message-ID: <576676.c7554299781@nixpkgs.nixlore.dev>
In-Reply-To: <576676@nixpkgs.nixlore.dev>
References: <576676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576676#issuecomment-7554299781
X-GitHub-Login: MiggL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lelgenio Thank you, `lessc.withPlugins (p: [ p.clean-css ])` works as expected.

So I guess the plugin was never intended to be implicitly included in the Nix package `lessc` then.
