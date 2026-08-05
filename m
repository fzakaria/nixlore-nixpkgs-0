From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linear: no bin/ launcher, `nix run nixpkgs#linear` fails on darwin
Date: Wed, 05 Aug 2026 17:35:44 +0000
Message-ID: <549164.c5195166989@nixpkgs.nixlore.dev>
In-Reply-To: <549164@nixpkgs.nixlore.dev>
References: <549164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549164#issuecomment-5195166989
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can though! It just takes a bit more elbow grease:
```nu
^open -na (NIXPKGS_ALLOW_UNFREE=1 nix-build '<nixpkgs>' -A linear --impure | path join Applications Linear.app)
```
This is for nushell, feel free to adapt to your shell of choice :)
