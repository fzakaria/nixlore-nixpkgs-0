From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Thu, 01 Oct 2026 23:32:41 +0000
Message-ID: <567691.c5942696096@nixpkgs.nixlore.dev>
In-Reply-To: <567691@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5942696096
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > or go back to the VM-based test.
> 
> Just use a VM test then.

Agreed, I've done that. It would be nice to have FUSE in container tests, given they're lighter, but this doesn't _appear_ possible right now. Or ever.
