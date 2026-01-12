From: "illia-bobyr" <illia-bobyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audible-cli: Remove fish completion generation
Date: Mon, 12 Jan 2026 21:44:32 +0000
Message-ID: <478564.c3740628282@nixpkgs.nixlore.dev>
In-Reply-To: <478564@nixpkgs.nixlore.dev>
References: <478564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478564#issuecomment-3740628282
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bash completion works fine for me, but I can't seem to get `zsh` completion to work either. Is this just a me problem?

I did not test zsh.
But at the moment, this package installs an invalid fish completion script, as it contains zsh code.
As a result, after I install this package, every time I start my fish shell, I see an error.
There is actually no fish completion script, so the change is to just disable was never worked.
