From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speechd: fix broken Generic Synth
Date: Wed, 31 Dec 2025 01:39:24 +0000
Message-ID: <475182.c3701099579@nixpkgs.nixlore.dev>
In-Reply-To: <475182@nixpkgs.nixlore.dev>
References: <475182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475182#issuecomment-3701099579
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Soup-64 Why are you merging the `master` branch into this feature branch? We should typically keep a feature branch flat. (I personally use such hacks only on a draft PR depending on other PRs.)
> > Maybe you want to `git rebase` your feature branch onto the tip of the `master` branch instead.
> 
> I think something goofy happened with my local setup, I'll try to fix that.

Should be fixed now, going to toss github-desktop out the window now.

I've also removed a line in postPatch (thanks @getchoo ) that was causing this to fail since the changes here effectively replace what the line was doing with replacing /bin/bash (but better since the bug is actually fixed).
