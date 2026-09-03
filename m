From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: add rocm support
Date: Thu, 03 Sep 2026 14:42:17 +0000
Message-ID: <558804.c5527456900@nixpkgs.nixlore.dev>
In-Reply-To: <558804@nixpkgs.nixlore.dev>
References: <558804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558804#issuecomment-5527456900
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > You think we should define a local scope?
> > 
> > 
> > Definitely not if you ask me. A user reading the code should figure that out by reading the default `config.rocmSupport` value.
> 
> To clarify, my question was aimed at whether it would make sense to add a `rocmSupport` flag to UCX, UCC, etc., separately (so it gets enabled when the global `config.rocmSupport` is set).

They already had one, luckily :)
