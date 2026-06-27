From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fixes systemd-boot assertion issue introduced by #535309
Date: Sat, 27 Jun 2026 10:37:51 +0000
Message-ID: <535825.c4816809471@nixpkgs.nixlore.dev>
In-Reply-To: <535825@nixpkgs.nixlore.dev>
References: <535825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535825#issuecomment-4816809471
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ninelore Yes it's true, in the case of `linuxManualConfig`, the features could actually be inferred. I think that my argument then only holds when the user really creates a custom pkg, like something created from a precompiled kernel.

So, by inferring the features, we can fix both `26.05` and `unstable` with the same solution.

I would still change `systemd-boot.nix` to be more strict though.
