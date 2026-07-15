From: "csanthiago" <csanthiago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.250.0 -> 3.253.0
Date: Wed, 15 Jul 2026 21:07:02 +0000
Message-ID: <542162.c4985277375@nixpkgs.nixlore.dev>
In-Reply-To: <542162@nixpkgs.nixlore.dev>
References: <542162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542162#issuecomment-4985277375
X-GitHub-Login: csanthiago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also removed the x86_64-darwin platform from data.nix and update.sh
> 
> I don't see it removed from data.nix in the diff?

Sorry, was removed from `data.nix` by https://github.com/NixOS/nixpkgs/commit/fdb820602ba46f2f08019e0629c65073675b32e3, and I removed from the update to not generate for it anymore.
