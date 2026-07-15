From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/tmux: fix newSession option
Date: Wed, 15 Jul 2026 18:53:55 +0000
Message-ID: <542324.c4984221418@nixpkgs.nixlore.dev>
In-Reply-To: <542324@nixpkgs.nixlore.dev>
References: <542324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542324#issuecomment-4984221418
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

> Removing the `-s "0"`causes `tmux` to attach to any running session or to create and attach to session 0.

When I test this on NixOS, `tmux` creates 0 AND 1 and attaches to 1.  
Your goal is that `tmux` (without `attach`) only creates and attaches to 0, right?
Did you `tmux kill-server` in between tests? Or is there something odd going on on my machine?

> I built and tested on nix

meaning NixOS, not just Nix on some other distro, right? considering it's a module, just to make sure we're on the same page
