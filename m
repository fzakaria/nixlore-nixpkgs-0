From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renovate
Date: Wed, 03 Sep 2025 13:40:10 +0000
Message-ID: <439811.c3249307828@nixpkgs.nixlore.dev>
In-Reply-To: <439811@nixpkgs.nixlore.dev>
References: <439811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439811#issuecomment-3249307828
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (context is your PR comment)
> 
> > Afaict this backport broke renovate.
> > 
> > https://hydra.nixos.org/job/nixos/release-25.05/nixpkgs.renovate.x86_64-linux
> 
> I reverted 3cbc983bef50df92e753ba7742b34e07473b50b2 and `renovate` still fails to build, it's unrelated to this PR, but I'm investigating the cause

Oh, I am sorry. It was the first related change I found and the timing matched. But I had not confirmed it.
