From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix flake update` on system flake seems to break `nixos-rebuild` some times
Date: Fri, 18 Jul 2025 12:20:12 +0000
Message-ID: <426332.c3089306755@nixpkgs.nixlore.dev>
In-Reply-To: <426332@nixpkgs.nixlore.dev>
References: <426332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426332#issuecomment-3089306755
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dvdauthor` fails to build, so report _that_.

And that was fixed, see https://github.com/NixOS/nixpkgs/issues/426212, so next step is to just wait. But this is issue should be closed as duplicate.

> * why does this happen?
> * is it error on my side, or nixpkgs side?

You have to read the error. In this case the issue was in nixpkgs, next time it might not be.
