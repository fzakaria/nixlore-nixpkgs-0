From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-git-prompt: drop
Date: Sun, 14 Dec 2025 01:30:35 +0000
Message-ID: <437745.c3650028727@nixpkgs.nixlore.dev>
In-Reply-To: <437745@nixpkgs.nixlore.dev>
References: <437745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437745#issuecomment-3650028727
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've a working version at https://github.com/loganbarnett/dotfiles/blob/master/nix/derivations/zsh-git-prompt.nix (https://github.com/LoganBarnett/dotfiles/commit/f0fdef3f144f9721c02bed3837fed8d4058dab1a if you want the pinned commit and the dressings).  This uses the newer version per @wolfgangwalther's suggestion.  In my simplistic case, it works for me.

https://github.com/user-attachments/assets/512c7293-dd9a-4a50-8693-ad543464ce83

It wasn't an exact shoe in - I had to update the derivation quite a bit.  There's a means of hitting a Python or Haskell script (but defaults to vanilla `git status`), and I haven't tested that and I expect the Haskell version will not work, because I stripped the Haskell compiling due to difficulties I encountered.

If y'all like it, I can submit a PR.
