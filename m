From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: option for open kernel modules is no longer nullable
Date: Wed, 03 Jun 2026 15:32:10 +0000
Message-ID: <521084.c4614069498@nixpkgs.nixlore.dev>
In-Reply-To: <521084@nixpkgs.nixlore.dev>
References: <521084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521084#issuecomment-4614069498
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What exactly is this trying to solve? Because it doesn't really look at the downstream effects of this change.

https://github.com/justDeeevin/nixpkgs/blob/7e0bc298d4618ba9916fa7652fbb460ef047156b/nixos/modules/hardware/video/nvidia.nix#L416-L422

Because as far as I can see, if you leave it to a default value of 'null' then it would trigger the assertion.
