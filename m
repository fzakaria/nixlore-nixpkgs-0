From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Thu, 11 Dec 2025 21:43:50 +0000
Message-ID: <469788.c3643908166@nixpkgs.nixlore.dev>
In-Reply-To: <469788@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#issuecomment-3643908166
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the pings, I think the bot requested everyone for review since this removes an obsolete K3s path from a formatting exception in ci/default.nix. CI itself isn't actually touched in any way.

Let's move the changes to `ci/default.nix` to a separate PR so this can be reviewed without requesting review from unrelated people
