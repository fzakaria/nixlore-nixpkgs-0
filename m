From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.4.1 -> 1.5.0
Date: Sun, 04 Oct 2026 11:55:42 +0000
Message-ID: <570102.c5979664823@nixpkgs.nixlore.dev>
In-Reply-To: <570102@nixpkgs.nixlore.dev>
References: <570102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570102#issuecomment-5979664823
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tried the new lua animation feature? I personally don't use it and haven't tested if it requires new runtime deps.

No I haven't used any animations yet. I just tried now but couldn't get the builtin animations to work either, so it might be a testing problem on my side.

I copied the `/etc/ly/config.ini`, made the copy writable, added `animation=doom` to it and tried to load it with `/nix/store/6kvfhrxvgdgh5bfwj3r9rc5gqxgkw6wh-ly-1.5.0/bin/ly -c animated.ini`. Animations didn't show though. Neither builtin animation like `doom` nor the downloaded lua animation mentioned in the changelog.

I noticed that the README of the master branch switched from `config.ini` to `config.lua`. Tried with that too in case they just forgot to update the README before tagging the 1.5.0 release, but that didn't work either.
