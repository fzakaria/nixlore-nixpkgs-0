From: "wolcen" <wolcen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Wed, 01 Apr 2026 19:22:45 +0000
Message-ID: <494539.c4172446756@nixpkgs.nixlore.dev>
In-Reply-To: <494539@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#issuecomment-4172446756
X-GitHub-Login: wolcen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm confused why...not sure I understand how this happens - unless something else changed on the docker side, maybe?

It **does** work for me I specifically link the current `cli-plugins` into `~/.docker` (since the custom folders are still also checked).

`ln -s $(dirname $(readlink -f $(which docker-buildx))) ~/.docker`
