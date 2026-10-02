From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: 5.4.7 -> 5.4.9
Date: Fri, 02 Oct 2026 14:35:58 +0000
Message-ID: <569266.c5954766752@nixpkgs.nixlore.dev>
In-Reply-To: <569266@nixpkgs.nixlore.dev>
References: <569266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569266#issuecomment-5954766752
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you have access to some remote builders (the nix-community one), then it's easy to run a nixpkgs-review over there (lua rebuilds are not THAT huge). Otherwise I would build the interpreter plus some of the popular/core packages and see if that's fine. I encourage you to apply for a nix-community builder access if you haven't done it by now. As a maintainer you are legitimate to do so.

I have access to remote-builders.
nixpkgs-review on darwin is running. The linux one seems to have aborted with `memory budget of 8192 MiB exceeded (8195 MiB in use), killing worker 10478 ('x86_64-linux.heroic', 2194 MiB)`
