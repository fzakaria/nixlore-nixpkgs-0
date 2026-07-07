From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stremio-linux-shell: 1.0.2 -> 1.1.2; install more files
Date: Tue, 07 Jul 2026 14:34:44 +0000
Message-ID: <538322.c4904971658@nixpkgs.nixlore.dev>
In-Reply-To: <538322@nixpkgs.nixlore.dev>
References: <538322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538322#issuecomment-4904971658
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my personal deriv I actually just keep a separate option called noDecor, it works but in this instance it would not be cached by the cachix. This could be solved by making an unwrapped stremio package, and then a wrapped one for adding flags, but this seems much more complicated than is really required.

So in this sense I think it's fine to merge as is and maybe open communications with upstream about it.

Thanks for keeping this PR up to date - if you haven't already you can drop the link in the pr review matrix channel and hopefully get it merged.

Using the nixpkgs merge bot is probably preferable here, though it's only allowed for us lowly maintainers if the original PR is opened automatically by the bot.

Once the derivation is more stable we could maybe wait for the auto PR so it's faster for us to merge.

Tldr: lgtm
