From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frama-c: 31.0 -> 32.1
Date: Fri, 24 Apr 2026 08:07:13 +0000
Message-ID: <512924.c4311631780@nixpkgs.nixlore.dev>
In-Reply-To: <512924@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924#issuecomment-4311631780
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we could keep a second `framac` package that would depend on `frama-c` and that is marked as deprecated? It would make the transition easier for people depending on it, wdyt?

Yes, I added an alias in [‎pkgs/top-level/aliases.nix](https://github.com/NixOS/nixpkgs/pull/512924/changes#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3)

Or do you mean people depending on the framac package being the way it currently is?
The only visible change should be the version bump and Ivette not being included anymore
