From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Fri, 24 Apr 2026 11:15:02 +0000
Message-ID: <513033.c4312726562@nixpkgs.nixlore.dev>
In-Reply-To: <513033@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#issuecomment-4312726562
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @TheNeikos I could/should've caught this with existing tests
> 
> What do you mean? Are they included but not run?

They are defined in `pkgs/build-support/vm/test.nix`, but they have to be invoked manually via `tests.vmTools.*`, and because they include import-from-derivation I don't think they are run automatically.
