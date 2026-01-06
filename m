From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Tue, 06 Jan 2026 09:58:52 +0000
Message-ID: <477297.c3714020666@nixpkgs.nixlore.dev>
In-Reply-To: <477297@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#issuecomment-3714020666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This PR was opened before yours fixing atopile on master so it's quite unreasonable of you to expect me to now also add a fix for that.
> 
> Sure, that makes sense. How would you suggest fixing it now? Doing the same kind of overrides as in `pkgs/by-name` packages?

I was gonna use `overrideScope` in `pkgs/by-name/at/atopile/package.nix` and mark `python3Packages.atopile` broken but we actually just patch it: https://github.com/NixOS/nixpkgs/pull/477400
