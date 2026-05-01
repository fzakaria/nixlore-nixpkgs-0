From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Fri, 01 May 2026 05:32:40 +0000
Message-ID: <515180.c4357994324@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4357994324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> resholve continually protects against new dependencies creeping in uncaught on every version update

This can also be achieved by the PR author of the version update running resholve manually, which would allow all of the Python 2 stuff to be moved to the resolve repo.
Running resholve can probably even be automated in the update script.
