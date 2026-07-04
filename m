From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/authelia: All secrets are globally readable in nix store
Date: Sat, 04 Jul 2026 16:59:27 +0000
Message-ID: <538350.c4883144676@nixpkgs.nixlore.dev>
In-Reply-To: <538350@nixpkgs.nixlore.dev>
References: <538350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538350#issuecomment-4883144676
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a specific reason why the authelia module does it this way?

More likely than not it's just the usage of *path literals* (at least in the example) and not strings. I.e. there's just some string interpolation going on which produces store path strings (as is usual with nix language). Does the actual configuration use quotes around the path or not (that's what the above comment is about).
