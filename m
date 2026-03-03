From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Tue, 03 Mar 2026 15:49:38 +0000
Message-ID: <464258.c3991938990@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3991938990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I wouldn't say its necessary to use GHA for this PR to be merged, surely? It seems like an artificial limitation to require GHA for it to work, although I note the CI checks for this PR seem to pass...

ignore that part, they should produce the same output as building it via a remote builder locally, just the sandbox may be more secure per default which is usually only a problem when doing local networking.

> With regards to macOS, I think its - for some reason - trying to compile the binary for x86_64, which `ld` is refusing because of the arm64 runner. I wonder what we can do to mitigate this.

I do not know, hence I suggested to just mark it broken for darwin and then I merge the PR. We know that it doesn't work, so we do not need to retry it on hydra over and over again.
