From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Mon, 02 Mar 2026 20:11:39 +0000
Message-ID: <464258.c3986663969@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3986663969
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I'm not clear on your response which sentence is responding to which.

However, I wouldn't say its necessary to use GHA for this PR to be merged, surely? It seems like an artificial limitation to require GHA for it to work, although I note the CI checks for this PR seem to pass...

With regards to macOS, I think its - for some reason - trying to compile the binary for x86_64, which `ld` is refusing because of the arm64 runner. I wonder what we can do to mitigate this.
