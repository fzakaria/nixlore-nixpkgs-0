From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Drop versions 2.32 and 2.33
Date: Sun, 19 Apr 2026 21:51:32 +0000
Message-ID: <505787.c4276895509@nixpkgs.nixlore.dev>
In-Reply-To: <505787@nixpkgs.nixlore.dev>
References: <505787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505787#issuecomment-4276895509
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Any chance to get it back? Or have a hack in nixpkgs to make ti work again?
> 
> I have a fix for that issue now BTW. See the issue for details.

Thanks for the fix! Unfortunately even `git` version is quite hard to use for `content-addressed`. A few more regressions:
- https://github.com/NixOS/nix/issues/15713: `builtins.readFile` hangup
- https://github.com/NixOS/nix/issues/15668: is very slow to do `.doi` checks before starting an actual build (~5 minutes for my desktop eval)
