From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/authelia: All secrets are globally readable in nix store
Date: Sat, 04 Jul 2026 22:18:38 +0000
Message-ID: <538350.c4883978511@nixpkgs.nixlore.dev>
In-Reply-To: <538350@nixpkgs.nixlore.dev>
References: <538350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538350#issuecomment-4883978511
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was confused why the authelia module wants paths instead of strings

It doesn't? It's a bit confusing, options with "type" `lib.types.path`  accept either strings or paths (as in Nix path types). Confusing, right? So I think just converting your definitions from path literals to strings would suffice.

Though of course there needs to be a better type in the module system to guard against such mishaps.
